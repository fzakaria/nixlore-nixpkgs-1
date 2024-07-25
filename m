From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinyarray: init at 1.2.4
Date: Thu, 25 Jul 2024 09:52:05 +0000
Message-ID: <329575.rc1691168959@nixpkgs.nixlore.dev>
In-Reply-To: <329575.patch.48efc1ab85f3@nixpkgs.nixlore.dev>
References: <329575@nixpkgs.nixlore.dev> <329575.patch.48efc1ab85f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329575#discussion_r1691168959
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinyarray/default.nix b/pkgs/development/python-modules/tinyarray/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-7NNCj9iki2H8XwpBPt4D4n2zod1T/NSeJKNtEaiimro=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
