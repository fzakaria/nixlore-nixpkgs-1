From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gol: init at 0.2.0
Date: Thu, 25 Jan 2024 13:40:56 +0000
Message-ID: <283537.rc1466395941@nixpkgs.nixlore.dev>
In-Reply-To: <283537@nixpkgs.nixlore.dev>
References: <283537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283537#discussion_r1466395941
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/gol/default.nix b/pkgs/applications/gis/gol/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +maven.buildMavenPackage rec {
> +  pname = "gol";
> +  version = "0.1.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "clarisma";
> +    repo = "gol-tool";
> +    rev = "${version}";

Don't need to wrap it in a string
```suggestion
    rev = version;
```
