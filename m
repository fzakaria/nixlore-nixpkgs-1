From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Thu, 05 Sep 2024 14:15:20 +0000
Message-ID: <318540.rc1745631038@nixpkgs.nixlore.dev>
In-Reply-To: <318540.rc1742405888@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev> <318540.rc1742405888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#discussion_r1745631038
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix b/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  rustc,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  lib,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "prometheus_folder_size_exporter";
> +  version = "0.5.1";

I had forgotten why I had done this, thanks for showing me the proper way to reference something beyond the normal tag
