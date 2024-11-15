From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmlinux-to-elf: init at 0-unstable-2024-07-20
Date: Fri, 15 Nov 2024 12:40:14 +0000
Message-ID: <355647.rc1843703765@nixpkgs.nixlore.dev>
In-Reply-To: <355647.patch.404329d2c6fb@nixpkgs.nixlore.dev>
References: <355647@nixpkgs.nixlore.dev> <355647.patch.404329d2c6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355647#discussion_r1843703765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "marin-m";
> +    repo = "vmlinux-to-elf";
> +    rev = "da14e789596d493f305688e221e9e34ebf63cbb8";
> +    sha256 = "sha256-GVoUIeJeLWCEFzrwiLX2h627ygQ7lX1qMp3hHT5O8O0=";
> +  };
> +
> +  dependencies = with python3.pkgs; [
> +    setuptools

```suggestion

  build-system = with python3.pkgs; [
    setuptools
  ];

  dependencies = with python3.pkgs; [
```
