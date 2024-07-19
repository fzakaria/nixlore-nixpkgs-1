From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-clipman: init at 0.2.3
Date: Fri, 19 Jul 2024 10:58:23 +0000
Message-ID: <326392.rc1684209502@nixpkgs.nixlore.dev>
In-Reply-To: <326392.patch.f2d6afbb9265@nixpkgs.nixlore.dev>
References: <326392@nixpkgs.nixlore.dev> <326392.patch.f2d6afbb9265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326392#discussion_r1684209502
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-clipman/package.nix b/pkgs/by-name/nw/nwg-clipman/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "nwg-clipman";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "nwg-piotr";
> +    repo = pname;

```suggestion
    repo = "nwg-clipman";
```
