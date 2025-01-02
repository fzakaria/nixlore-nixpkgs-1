From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 02 Jan 2025 11:21:33 +0000
Message-ID: <366194.rc1900777271@nixpkgs.nixlore.dev>
In-Reply-To: <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1900777271
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nik4.nix b/nixos/tests/nik4.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # The OpenStreetMap data from the first of January seems to be kept for at least 10 years
> +    url = "https://download.geofabrik.de/europe/andorra-240101.osm.pbf";
> +    hash = "sha256-9RylVK1C28e9qnc8Lu1VGcxS3lNlmjPTWcWvJJlmAf4=";
> +  };
> +in
> +{
> +  name = "nik4";
> +  meta.maintainers = with lib.maintainers; [ Luflosi ];

Please add Geospatial Team as a mainatainer.
