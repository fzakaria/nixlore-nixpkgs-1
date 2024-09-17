From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimRequireCheckHook: Fix dependency list
Date: Tue, 17 Sep 2024 09:58:11 +0000
Message-ID: <342240.c2355128588@nixpkgs.nixlore.dev>
In-Reply-To: <342240@nixpkgs.nixlore.dev>
References: <342240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342240#issuecomment-2355128588
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if there is another solution apart from rebasing the branch on master and running nixpkgs-review from there.

this is the way. Few plugins depend on `neovimRequireCheckHook` so if those build you should be good. No need for a full nixpkgs-review
