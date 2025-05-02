From: "vkravets" <vkravets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Fri, 02 May 2025 05:32:51 +0000
Message-ID: <402079.c2846387099@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2846387099
X-GitHub-Login: vkravets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more question for the workaround... a lot of packages uses `nodejs` which is default 20.19.0 at the 24.11... Is any way to override globally nodejs variable/package globally to `nodejs_22` as example...

Because I can do this by following:
```nix
pkgs.node2nix.override({
    nodejs=pkgs.nodejs_22;
})
```
But it should be done for all packages even transitive, which is not convinient in most of cases... can we override it globally somehow?
