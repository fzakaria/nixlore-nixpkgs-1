From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deterministic-zip: init at 5.2.0
Date: Mon, 28 Apr 2025 06:56:26 +0000
Message-ID: <355559.rc2063004626@nixpkgs.nixlore.dev>
In-Reply-To: <355559.patch.0c87aed8aa26@nixpkgs.nixlore.dev>
References: <355559@nixpkgs.nixlore.dev> <355559.patch.0c87aed8aa26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355559#discussion_r2063004626
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deterministic-zip/package.nix b/pkgs/by-name/de/deterministic-zip/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "deterministic-zip";
> +  version = "3.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "timo-reymann";
> +    repo = "deterministic-zip";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = "refs/tags/${version}";
```
