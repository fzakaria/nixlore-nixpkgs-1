From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: 252 -> 253, diffoscope: various improvements to the missing tools
Date: Sat, 09 Dec 2023 00:41:03 +0000
Message-ID: <273033.rc1421171846@nixpkgs.nixlore.dev>
In-Reply-To: <273033.patch.4e9e090585ae@nixpkgs.nixlore.dev>
References: <273033@nixpkgs.nixlore.dev> <273033.patch.4e9e090585ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273033#discussion_r1421171846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -112,16 +113,20 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  # docx2txt
> -  # getfacl
> +  # Darwin-specific tools:
>    # lipo
>    # otool
> -  # r2pipe
> +  # Other tools:
> +  # docx2txt <- makes tests broken:

IIRC we have the wrong variant of docx2txt
