From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: init at 5.0.0
Date: Fri, 07 Jun 2024 14:12:41 +0000
Message-ID: <309642.rc1631285847@nixpkgs.nixlore.dev>
In-Reply-To: <309642.patch.d5af8a049f00@nixpkgs.nixlore.dev>
References: <309642@nixpkgs.nixlore.dev> <309642.patch.d5af8a049f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309642#discussion_r1631285847
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchzip {
> +    url = "https://framagit.org/tractor/carburetor/-/archive/${version}/carburetor-${version}.zip";
> +    hash = "sha256-FI5fTk1mQv5PvQd3Ygcug3Mm2yrk07s5BpiiDK8GA6A=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
