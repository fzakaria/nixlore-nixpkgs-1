From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimRequireCheckHook: Fix dependency list
Date: Tue, 17 Sep 2024 09:40:52 +0000
Message-ID: <342240.c2355068912@nixpkgs.nixlore.dev>
In-Reply-To: <342240@nixpkgs.nixlore.dev>
References: <342240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342240#issuecomment-2355068912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope these mass rebuilds are not a problem...

This is why we targeted `staging`.



> nixpkgs-review would be nice

Unfortunately it is a mess to run it on `staging`.
I don't know if there is another solution apart from rebasing the branch on master and running `nixpkgs-review` from there.
