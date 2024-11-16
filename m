From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmlinux-to-elf: init at 0-unstable-2024-07-20
Date: Sat, 16 Nov 2024 07:16:03 +0000
Message-ID: <355647.rc1844927084@nixpkgs.nixlore.dev>
In-Reply-To: <355647.rc1843703765@nixpkgs.nixlore.dev>
References: <355647@nixpkgs.nixlore.dev> <355647.rc1843703765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355647#discussion_r1844927084
X-GitHub-Login: fidgetingbits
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

Thanks
