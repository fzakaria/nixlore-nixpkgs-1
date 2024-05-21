From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara-x: init at 0.3.0
Date: Tue, 21 May 2024 09:08:05 +0000
Message-ID: <313215.rc1607937112@nixpkgs.nixlore.dev>
In-Reply-To: <313215.patch.ea3f18fe96e4@nixpkgs.nixlore.dev>
References: <313215@nixpkgs.nixlore.dev> <313215.patch.ea3f18fe96e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313215#discussion_r1607937112
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "yara-x";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "VirusTotal";
> +    repo = "yara-x";
> +    rev = "v${version}";

r-ryantm will update it with its first update.

```suggestion
    rev = "refs/tags/v${version}";
```
