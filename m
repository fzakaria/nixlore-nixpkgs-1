From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages.mkKdeDerivation: move Qt Designer plugins out of $dev
Date: Fri, 26 Apr 2024 13:33:10 +0000
Message-ID: <305807.c2079407190@nixpkgs.nixlore.dev>
In-Reply-To: <305807@nixpkgs.nixlore.dev>
References: <305807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305807#issuecomment-2079407190
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not unless you explicitly depend on this specific output?

`dev` output wasn't explicitly depended upon either, but it do end up there.
