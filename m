From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx-cli: init at 1.11.0
Date: Tue, 12 Nov 2024 07:08:01 +0000
Message-ID: <337730.rc1837579137@nixpkgs.nixlore.dev>
In-Reply-To: <337730.rc1835375631@nixpkgs.nixlore.dev>
References: <337730@nixpkgs.nixlore.dev> <337730.rc1835375631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337730#discussion_r1837579137
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqttx-cli/package.nix b/pkgs/by-name/mq/mqttx-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fetchYarnDeps,
> +  fetchFromGitHub,
> +  lib,
> +  testers,
> +  mqttx-cli,
> +}:
> +
> +mkYarnPackage rec {

Fixed
