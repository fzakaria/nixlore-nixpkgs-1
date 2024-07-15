From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Mon, 15 Jul 2024 15:04:51 +0000
Message-ID: <316975.rc1677982332@nixpkgs.nixlore.dev>
In-Reply-To: <316975.patch.c1cb18cd9e20@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.patch.c1cb18cd9e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1677982332
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +  monado = applyPatches {
> +    src = fetchFromGitLab {
> +      domain = "gitlab.freedesktop.org";
> +      owner = "monado";
> +      repo = "monado";
> +      rev = "28cb225be12a8a55c221f22103c235aff6de3883";
> +      hash = "";

Same here
