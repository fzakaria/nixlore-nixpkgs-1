From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtnbdbackup: init at 2.18
Date: Tue, 07 Jan 2025 16:49:07 +0000
Message-ID: <368514.rc1905772795@nixpkgs.nixlore.dev>
In-Reply-To: <368514.rc1905766639@nixpkgs.nixlore.dev>
References: <368514@nixpkgs.nixlore.dev> <368514.rc1905766639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368514#discussion_r1905772795
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtnbdbackup/package.nix b/pkgs/by-name/vi/virtnbdbackup/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    lxml
> +    paramiko
> +    typing-extensions
> +    colorlog
> +  ];
> +
> +  nativeCheckInputs = [
> +    versionCheckHook

I can't seem to find any tests, just a cryptic directory `t` with a tests.bat file and a few other directories.
