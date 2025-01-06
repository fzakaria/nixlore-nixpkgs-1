From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Mon, 06 Jan 2025 22:40:24 +0000
Message-ID: <371449.rc1904709622@nixpkgs.nixlore.dev>
In-Reply-To: <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1904709622
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biosppy/default.nix b/pkgs/development/python-modules/biosppy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Biosignal Processing in Python";
> +    homepage = "https://github.com/scientisst/BioSPPy";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "biosspy";

Is this a typo for `biosppy`?
