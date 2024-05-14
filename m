From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.metaphlan: init at 4.1.0
Date: Tue, 14 May 2024 15:50:42 +0000
Message-ID: <311463.rc1600280295@nixpkgs.nixlore.dev>
In-Reply-To: <311463.r2055808587@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev> <311463.r2055808587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463#discussion_r1600280295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hclust2/package.nix b/pkgs/by-name/hc/hclust2/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, fetchFromGitHub
> +, nix-update-script
> +, python3Packages
> +, python3
> +, phylophlan

If this is a runtime requirement then it would be added to the inputs below.
