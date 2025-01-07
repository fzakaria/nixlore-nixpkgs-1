From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtnbdbackup: init at 2.18
Date: Tue, 07 Jan 2025 16:55:57 +0000
Message-ID: <368514.rc1905781807@nixpkgs.nixlore.dev>
In-Reply-To: <368514.rc1905766639@nixpkgs.nixlore.dev>
References: <368514@nixpkgs.nixlore.dev> <368514.rc1905766639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368514#discussion_r1905781807
X-GitHub-Login: l1npengfih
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

The package doesn't seem to use `pytest`
