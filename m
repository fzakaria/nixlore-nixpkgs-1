From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange-json: init at version 2.0.0
Date: Wed, 28 May 2025 00:14:49 +0000
Message-ID: <411337.rc2110580903@nixpkgs.nixlore.dev>
In-Reply-To: <411337.patch.75c88ebffe2a@nixpkgs.nixlore.dev>
References: <411337@nixpkgs.nixlore.dev> <411337.patch.75c88ebffe2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411337#discussion_r2110580903
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "melange-json";
> +  version = "2.0.0";
> +  src = fetchFromGitHub {
> +    owner = "melange-community";
> +    repo = pname;
> +    rev = version;

```suggestion
    repo = "melange-json";
    tag = version;
```
