From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geomag: init at 0.9.2015
Date: Fri, 17 May 2024 05:00:15 +0000
Message-ID: <312367.rc1604352260@nixpkgs.nixlore.dev>
In-Reply-To: <312367.patch.48b933589651@nixpkgs.nixlore.dev>
References: <312367@nixpkgs.nixlore.dev> <312367.patch.48b933589651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312367#discussion_r1604352260
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomag/default.nix b/pkgs/development/python-modules/geomag/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "geomag" ];
> +
> +  meta = {
> +    description = "Calculates magnetic variation/declination for any latitude/longitude/altitude,
> +for any date.";

```suggestion
    description = "Calculates magnetic variation/declination for any latitude/longitude/altitude,
for any date";
```

From https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes 

- Not end with a period (or any punctuation for that matter).
  - Not end with a period (or any punctuation for that matter).
