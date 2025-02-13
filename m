From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 09:58:20 +0000
Message-ID: <381653.rc1954190440@nixpkgs.nixlore.dev>
In-Reply-To: <381653.patch.893c19197383@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev> <381653.patch.893c19197383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#discussion_r1954190440
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pykickstart/package.nix b/pkgs/by-name/py/pykickstart/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gettext
> +    git
> +  ];
> +
> +  meta = {
> +    description = "Python package to interact with Kickstart files commonly found in the RPM world.";

```suggestion
    description = "Python package to interact with Kickstart files commonly found in the RPM world";
```
