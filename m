From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geomag: init at 0.9.2015
Date: Thu, 14 Nov 2024 17:54:48 +0000
Message-ID: <312367.rc1842664279@nixpkgs.nixlore.dev>
In-Reply-To: <312367.patch.48b933589651@nixpkgs.nixlore.dev>
References: <312367@nixpkgs.nixlore.dev> <312367.patch.48b933589651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312367#discussion_r1842664279
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomag/default.nix b/pkgs/development/python-modules/geomag/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "geomag" ];
> +
> +  meta = {
> +    description = "Calculates magnetic variation/declination for any latitude/longitude/altitude,
> +for any date";

```suggestion
    description = "Calculates magnetic variation/declination for any latitude/longitude/altitude/date";
```
