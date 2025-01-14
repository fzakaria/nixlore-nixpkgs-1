From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Tue, 14 Jan 2025 15:29:25 +0000
Message-ID: <373754.rc1915048274@nixpkgs.nixlore.dev>
In-Reply-To: <373754.patch.9d514ed45c99@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev> <373754.patch.9d514ed45c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#discussion_r1915048274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.11.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "stalwartlabs";
> +    repo = "mail-server";
> +    tag = "v${version}";
> +    hash = "sha256-Ku6WfsEpBCR4HbS3HTQLmoJipJT1heZ3AQvPSbnc7tI=";
> +    fetchSubmodules = true;

Which submodule?
