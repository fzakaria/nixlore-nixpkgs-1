From: "nelzblooket" <nelzblooket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] pre-commit: 4.0.1 -> 4.1.0
Date: Wed, 22 Jan 2025 17:57:10 +0000
Message-ID: <375685.rc1925742514@nixpkgs.nixlore.dev>
In-Reply-To: <375685.rc1924535901@nixpkgs.nixlore.dev>
References: <375685@nixpkgs.nixlore.dev> <375685.rc1924535901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375685#discussion_r1925742514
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

Thanks! I was able to get that to work! 🎉
