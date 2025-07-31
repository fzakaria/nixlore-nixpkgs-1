From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tochd: init at 0.13-unstable-2024-06-08
Date: Thu, 31 Jul 2025 05:31:08 +0000
Message-ID: <415377.rc2244388339@nixpkgs.nixlore.dev>
In-Reply-To: <415377.patch.080d120fd99c@nixpkgs.nixlore.dev>
References: <415377@nixpkgs.nixlore.dev> <415377.patch.080d120fd99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415377#discussion_r2244388339
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tochd/package.nix b/pkgs/by-name/to/tochd/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "thingsiplay";
> +    repo = "tochd";
> +    rev = "eea871b51cd4962d23a6426194f6f524e864c0ac";
> +    hash = "sha256-lpDROCiXyfM4OdXBNGkEhD3T2c8aS8QyF7etHC5tQ8M=";
> +  };
> +
> +  build-system = with python3.pkgs; [

```suggestion
  build-system = with python3Packages; [
```
