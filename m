From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Tue, 19 Nov 2024 15:58:53 +0000
Message-ID: <357313.rc1848631120@nixpkgs.nixlore.dev>
In-Reply-To: <357313.patch.8ed61e2dabd6@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.patch.8ed61e2dabd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1848631120
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airportsdata/default.nix b/pkgs/development/python-modules/airportsdata/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  meta = with lib; {
> +    description = "Extensive database of location and timezone data for nearly every operational airport";
> +    homepage = "https://github.com/mborsetti/airportsdata/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ danieldk ];
> +  };

```suggestion
  meta = {
    description = "Extensive database of location and timezone data for nearly every operational airport";
    homepage = "https://github.com/mborsetti/airportsdata/";
    changelog = "https://github.com/mborsetti/airportsdata/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ danieldk ];
  };
```
