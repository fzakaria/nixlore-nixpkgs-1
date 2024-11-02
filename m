From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:27:05 +0000
Message-ID: <353157.rc1826597486@nixpkgs.nixlore.dev>
In-Reply-To: <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev> <353157.patch.4b6a0f744493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#discussion_r1826597486
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asmc/package.nix b/pkgs/by-name/as/asmc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = {
> +    description = "MASM‐compatible assembler";
> +    homepage = "https://github.com/nidud/asmc";
> +    license = lib.licenses.gpl2Only;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    platforms = lib.systems.inspect.patternLogicalAnd lib.systems.inspect.patterns.isx86 lib.systems.inspect.patterns.isLinux;
> +  };

Should have maintainers IMO.
You can put me if you want. If you'd like to join feel free.
