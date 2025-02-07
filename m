From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butler: init at 15.24.0
Date: Fri, 07 Feb 2025 23:12:41 +0000
Message-ID: <379452.rc1947305634@nixpkgs.nixlore.dev>
In-Reply-To: <379452.rc1947289940@nixpkgs.nixlore.dev>
References: <379452@nixpkgs.nixlore.dev> <379452.rc1947289940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379452#discussion_r1947305634
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  doCheck = false; # disabled because the tests don't work in a non-FHS compliant environment.
> +
> +  vendorHash = "sha256-A6u7bKI7eoptkjBuXoQlLYHkEVtrl8aNnBb65k1bFno=";
> +
> +  meta = {
> +    description = "Command-line itch.io helper";
> +    homepage = "http://itch.io";

> I've been informed platforms should be left empty so that it inherits buildGoModule's defaults (defaults to platforms that Go supports).

Good to know. Thanks.

> I've dug around for commits for changelog changes and I can't find anything ([previous butler init](https://github.com/NixOS/nixpkgs/commit/e9b39ae01c1af6f4be2359a19c0817656412d82c) has no changelog). I'm not sure what you're asking for, I'm sorry!

https://github.com/itchio/butler/releases/tag/v15.24.0/CHANGELOG.md . And then you can replace the version with your version here.
