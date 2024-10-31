From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certdump: unstable-2023-07-12 -> 0-unstable-2023-12-25
Date: Thu, 31 Oct 2024 20:10:48 +0000
Message-ID: <352540.rc1825108368@nixpkgs.nixlore.dev>
In-Reply-To: <352540.patch.774b5ead0b87@nixpkgs.nixlore.dev>
References: <352540@nixpkgs.nixlore.dev> <352540.patch.774b5ead0b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352540#discussion_r1825108368
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    description = "Dump certificates from PE files in different formats";
> +    mainProgram = "CertDump";
> +    homepage = "https://github.com/secana/CertDump";
> +    longDescription = ''
> +      Cross-Platform tool to dump the signing certificate from a Portable Executable (PE) file.
> +    '';
> +    license = lib.licenses.asl20;
> +    maintainers = builtins.attrValues { inherit (lib.maintainers) baloo; };

What's up with this, It probably has worse performance than `[ lib.maintainers.baloo ]`.
