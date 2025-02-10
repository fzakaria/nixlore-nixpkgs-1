From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ghome-foyer-api: init at 1.1.1
Date: Mon, 10 Feb 2025 16:40:01 +0000
Message-ID: <380790.rc1949490977@nixpkgs.nixlore.dev>
In-Reply-To: <380790.patch.9dd096c8076b@nixpkgs.nixlore.dev>
References: <380790@nixpkgs.nixlore.dev> <380790.patch.9dd096c8076b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380790#discussion_r1949490977
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ghome-foyer-api/default.nix b/pkgs/development/python-modules/ghome-foyer-api/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = [
> +    grpcio
> +    hatch-vcs
> +    protobuf
> +  ];
> +
> +  meta = {
> +    description = "";

```suggestion
    description = "Generated Python protobuf stubs for Google Home internal API";
```
