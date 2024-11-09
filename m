From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx-cli: init at 1.11.0
Date: Sat, 09 Nov 2024 13:43:03 +0000
Message-ID: <337730.rc1835375631@nixpkgs.nixlore.dev>
In-Reply-To: <337730.patch.2b71ca95bac9@nixpkgs.nixlore.dev>
References: <337730@nixpkgs.nixlore.dev> <337730.patch.2b71ca95bac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337730#discussion_r1835375631
X-GitHub-Login: FliegendeWurst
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

Could you use the yarn hooks instead?

#324246
