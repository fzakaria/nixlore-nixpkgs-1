From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 03:18:41 +0000
Message-ID: <307880.rc1669611221@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1669523428@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1669523428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669611221
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    (fetchFromGitHub {
> +      name = "tapi-src";
> +      owner = "apple-oss-distributions";
> +      repo = "tapi";
> +      rev = "tapi-${finalAttrs.version}";
> +      hash = "sha256-YeaA2OeSY1fXYJHPJJ0TrVC1brspSvutBtPMPGX6Y1o=";
> +    })
> +    # Don’t pull down the entire repo when only a few projects are needed.

You’re right. That’s an obsolete comment. I’ll update it to match the other ones about not being able to use `fetchgit` in the bootstrap.
