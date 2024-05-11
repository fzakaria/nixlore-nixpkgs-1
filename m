From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyk: 3.26.0 -> 3.33.0
Date: Sat, 11 May 2024 14:41:59 +0000
Message-ID: <309594.rc1597459003@nixpkgs.nixlore.dev>
In-Reply-To: <309594.patch.d95cd83e5bf0@nixpkgs.nixlore.dev>
References: <309594@nixpkgs.nixlore.dev> <309594.patch.d95cd83e5bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309594#discussion_r1597459003
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/waybackpy/default.nix b/pkgs/development/python-modules/waybackpy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "3.0.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-SXo3F1arp2ROt62g69TtsVy4xTvBNMyXO/AjoSyv+D8=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
