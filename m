From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: 0-unstable-2024-11-25 -> 0-unstable-2025-01-10
Date: Fri, 10 Jan 2025 22:12:38 +0000
Message-ID: <372758.rc1911535696@nixpkgs.nixlore.dev>
In-Reply-To: <372758.patch.0ffc8213d842@nixpkgs.nixlore.dev>
References: <372758@nixpkgs.nixlore.dev> <372758.patch.0ffc8213d842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372758#discussion_r1911535696
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
> @@ -8,13 +8,13 @@
>  python3.pkgs.toPythonModule (
>    python3.pkgs.buildPythonApplication rec {
>      pname = "searxng";
> -    version = "0-unstable-2024-11-25";
> +    version = "0-unstable-2024-01-10";

Can you double check the date? Isn't 2025 instead of 2024 ?
