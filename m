From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 24.4.1.951-1 -> 24.7.1.1120-1
Date: Wed, 30 Oct 2024 09:55:05 +0000
Message-ID: <341897.rc1822253832@nixpkgs.nixlore.dev>
In-Reply-To: <341897.patch.38d1b219bd6f@nixpkgs.nixlore.dev>
References: <341897@nixpkgs.nixlore.dev> <341897.patch.38d1b219bd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341897#discussion_r1822253832
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -54,15 +54,15 @@
> [...]
>  let
>    version = {
> -    corporate = "24.4.3.1073-1";
> -    beta = "24.4.1.952-1";
> -    stable = "24.4.1.951-1";
> +    corporate = "24.7.1.1195-1";
> +    beta = "24.7.1.1124-1";
> +    stable = "24.7.1.1120-1";

This version does not work (404 error)
