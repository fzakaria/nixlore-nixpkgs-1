From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Thu, 21 Dec 2023 01:45:50 +0000
Message-ID: <273740.rc1433352657@nixpkgs.nixlore.dev>
In-Reply-To: <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1433352657
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,56 @@
> [...]
> +    #
> +    # Note also that upstream has announced that they will put less time and
> +    # energy for the project:
> +    #
> +    # https://github.com/tectonic-typesetting/tectonic/discussions/1122
> +    #
> +    # Hence, we can be rather confident that for the near future, the online
> +    # Tex bundle won't be updated and hence the biblatex distributed there

Nit: either `TeX` or `tex`. Sorry for my OCD...
