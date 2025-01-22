From: "nelzblooket" <nelzblooket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] pre-commit: 4.0.1 -> 4.1.0
Date: Wed, 22 Jan 2025 00:41:18 +0000
Message-ID: <375685.rc1924535901@nixpkgs.nixlore.dev>
In-Reply-To: <375685.patch.3b18c95bc823@nixpkgs.nixlore.dev>
References: <375685@nixpkgs.nixlore.dev> <375685.patch.3b18c95bc823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375685#discussion_r1924535901
X-GitHub-Login: nelzblooket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
> @@ -28,7 +28,7 @@ buildPythonApplication rec {
>      owner = "pre-commit";
>      repo = "pre-commit";
>      tag = "v${version}";
> -    hash = "sha256-qMNnzAxJOS7mabHmGYZ/VkDrpaZbqTJyETSCxq/OrGQ=";
> +    hash = "sha256-XXXnzAxJOS7mabHmGYZ/VkDrpaZbqTJyETSCxq/OrGQ=";

I am _stumped_ on how to find or generate the correction SHA here... !?!?!
