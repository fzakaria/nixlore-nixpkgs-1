From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomarkdoc: init at 1.1.0
Date: Tue, 16 Jan 2024 01:15:57 +0000
Message-ID: <279440.rc1452835113@nixpkgs.nixlore.dev>
In-Reply-To: <279440.r1822391968@nixpkgs.nixlore.dev>
References: <279440@nixpkgs.nixlore.dev> <279440.r1822391968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279440#discussion_r1452835113
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomarkdoc/default.nix b/pkgs/development/tools/gomarkdoc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  pname = "gomarkdoc";
> +  version = "1.1.0";
> +  src = fetchFromGitHub {
> +    owner = "princjef";
> +    repo = "gomarkdoc";
> +    rev = "v${version}";
> +    sha256 = "sha256-eMH+F1ZXAKHqnrvOJvCETm2NiDwY03IFHrDNYr3jaW8=";

```suggestion
    hash = "sha256-eMH+F1ZXAKHqnrvOJvCETm2NiDwY03IFHrDNYr3jaW8=";
```
the sha256 key is more or less deprecated and you should use hash instead.
