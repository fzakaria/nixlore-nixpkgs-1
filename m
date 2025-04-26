From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] analyzeMFT: init at 3.0.7.1
Date: Sat, 26 Apr 2025 04:03:50 +0000
Message-ID: <401893.rc2061148775@nixpkgs.nixlore.dev>
In-Reply-To: <401893.patch.ea5e74a5179b@nixpkgs.nixlore.dev>
References: <401893@nixpkgs.nixlore.dev> <401893.patch.ea5e74a5179b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401893#discussion_r2061148775
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/analyzeMFT/package.nix b/pkgs/by-name/an/analyzeMFT/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +python3.pkgs.buildPythonApplication {
> +  pname = "analyzeMFT";
> +  version = "3.0.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "rowingdude";
> +    repo = "analyzeMFT";
> +    rev = "efcefc008b3b691814055f03fa54ceb3e2fe2d8f";

```suggestion
    tag = "v${version}";
```
