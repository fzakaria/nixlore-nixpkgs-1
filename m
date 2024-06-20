From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vosk: init at 0.3.45
Date: Thu, 20 Jun 2024 00:18:13 +0000
Message-ID: <303328.rc1646774356@nixpkgs.nixlore.dev>
In-Reply-To: <303328.patch.2ee8e973db8d@nixpkgs.nixlore.dev>
References: <303328@nixpkgs.nixlore.dev> <303328.patch.2ee8e973db8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303328#discussion_r1646774356
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    python = "py3";
> +    dist = "py3";
> +    platform = "manylinux_2_12_x86_64.manylinux2010_x86_64";
> +
> +    hash = "sha256-JeAlCTxDmdcnj1Q1aO2MxUYKw6S/SMI2c6zh4l0mYZ8=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
