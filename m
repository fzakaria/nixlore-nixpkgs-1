From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: init at 0.21.0
Date: Fri, 31 Jan 2025 23:19:34 +0000
Message-ID: <374312.rc1938081283@nixpkgs.nixlore.dev>
In-Reply-To: <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
References: <374312@nixpkgs.nixlore.dev> <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374312#discussion_r1938081283
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  inter,
> +  python3,
> +  srcOnly,
> +  removeReferencesTo,
> +  pnpm_9,
> +}:
> +let
> +  version = "0.21.0";

As you are using `finalAttrs` to get/inherit the version, this could be inlined.
