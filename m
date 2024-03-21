From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenv: init 1.2.0
Date: Thu, 21 Mar 2024 22:25:07 +0000
Message-ID: <297642.rc1534761515@nixpkgs.nixlore.dev>
In-Reply-To: <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
References: <297642@nixpkgs.nixlore.dev> <297642.patch.0bbf8e0e9af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297642#discussion_r1534761515
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "OpenTofu, Terraform and Terragrunt version manager, written in Go.";
> +    mainProgram = "tenv";
> +    homepage = "https://github.com/tofuutils/tenv";
> +    license = licenses.mit;

Looking at the Repo, it uses the Apache License (https://github.com/tofuutils/tenv/blob/main/LICENSE), not the MIT.
