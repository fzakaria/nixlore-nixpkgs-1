From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Wed, 27 Mar 2024 20:33:29 +0000
Message-ID: <276937.rc1541992788@nixpkgs.nixlore.dev>
In-Reply-To: <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1541992788
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pyqt5
> +    pyyaml
> +    sip
> +    tkinter
> +    setuptools

```suggestion
```
