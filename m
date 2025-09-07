From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fitparse: init at 1.2.0; garmin-grafana: init at 0.3.0
Date: Sun, 07 Sep 2025 17:03:32 +0000
Message-ID: <403107.rc2328766479@nixpkgs.nixlore.dev>
In-Reply-To: <403107.patch.f179b6d645a0@nixpkgs.nixlore.dev>
References: <403107@nixpkgs.nixlore.dev> <403107.patch.f179b6d645a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403107#discussion_r2328766479
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garmin-grafana/package.nix b/pkgs/by-name/ga/garmin-grafana/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "0.3.0";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "arpanghosh8453";
> +    repo = "garmin-grafana";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
