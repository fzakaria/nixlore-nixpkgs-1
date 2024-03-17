From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Sun, 17 Mar 2024 22:27:38 +0000
Message-ID: <296697.rc1527628437@nixpkgs.nixlore.dev>
In-Reply-To: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1527628437
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  pname = "sharkey";
> +  version = "2024.3.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "TransFem-org";
> +    repo = "Sharkey";
> +    domain = "activitypub.software";
> +    rev = "${finalAttrs.version}";

Nit: unnecessary quotes & interpolation
