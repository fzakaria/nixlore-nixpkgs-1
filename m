From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 08 Jan 2025 00:58:44 +0000
Message-ID: <371449.rc1906203951@nixpkgs.nixlore.dev>
In-Reply-To: <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1906203951
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biosppy/default.nix b/pkgs/development/python-modules/biosppy/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = {
> +    description = "Biosignal Processing in Python";
> +    homepage = "https://github.com/scientisst/BioSPPy";
> +    changelog = "https://github.com/scientisst/BioSPPy/releases/tag/v${version}";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "biosppy";

The output does not appear to contain `bin/` at all, so please remove `mainProgram` (or if `biosppy`/`neurokit2` CLI programs are meant to be installed, ensure this is the case)
