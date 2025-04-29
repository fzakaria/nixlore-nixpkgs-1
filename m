From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-chat-exporter: 0.10.5 -> 0.12.0
Date: Tue, 29 Apr 2025 14:24:39 +0000
Message-ID: <402753.rc2066683726@nixpkgs.nixlore.dev>
In-Reply-To: <402753.patch.bb3317553557@nixpkgs.nixlore.dev>
References: <402753@nixpkgs.nixlore.dev> <402753.patch.bb3317553557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402753#discussion_r2066683726
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix b/pkgs/by-name/wh/whatsapp-chat-exporter/package.nix
> @@ -4,16 +4,19 @@
>    fetchFromGitHub,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  version = "0.12.0";

You don't necessarily have to avoid using recursive (This recommendation is not binding).
