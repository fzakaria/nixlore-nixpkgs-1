From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RABBIT: init at 1.0.0
Date: Sun, 31 Mar 2024 10:56:58 +0000
Message-ID: <300209.rc1545612061@nixpkgs.nixlore.dev>
In-Reply-To: <300209.patch.68a3400aadd2@nixpkgs.nixlore.dev>
References: <300209@nixpkgs.nixlore.dev> <300209.patch.68a3400aadd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300209#discussion_r1545612061
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "RABBIT";
> +    rev = version;
> +    hash = "sha256-IRG3OcWutkZA4oegeEIDyaIadl3dLaMneqOt/H2/Il4=";
> +  };
> +
> +  pythonRelaxDeps = true;
> +
> +  nativeBuildInputs = [

... and this as

```suggestion
  build-system = [
```
