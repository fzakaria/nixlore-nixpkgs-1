From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add mqtt-exporter
Date: Wed, 06 Nov 2024 12:46:18 +0000
Message-ID: <289395.rc1830962044@nixpkgs.nixlore.dev>
In-Reply-To: <289395.r2418184228@nixpkgs.nixlore.dev>
References: <289395@nixpkgs.nixlore.dev> <289395.r2418184228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289395#discussion_r1830962044
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "mqtt-exporter";
> +  version = "1.4.2";
> +  pyproject = true;
> +
> +  disabled = python3Packages.pythonOlder "3.8";

Oldest Python we have is 3.9
```suggestion
```
