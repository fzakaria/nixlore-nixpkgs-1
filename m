From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Sun, 12 May 2024 06:26:36 +0000
Message-ID: <310701.rc1597561710@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.46acfdd4a070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597561710
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwinput/default.nix b/pkgs/development/python-modules/pwinput/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ setuptools ];
> +  propagatedBuildInputs = [ pytest ];
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A cross-platform Python module that displays **** for password input. Works on Windows, unlike getpass. Formerly called stdiomask.";

A lot of this information is irrelevant especially since Nix does not run on Windows
```suggestion
    description = "Python module that masks password input";
```
