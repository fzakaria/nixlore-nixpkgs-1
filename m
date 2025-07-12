From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paru: 2.0.4 -> 2.1.0
Date: Sat, 12 Jul 2025 14:21:18 +0000
Message-ID: <424383.rc2202688724@nixpkgs.nixlore.dev>
In-Reply-To: <424383.rc2202430405@nixpkgs.nixlore.dev>
References: <424383@nixpkgs.nixlore.dev> <424383.rc2202430405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424383#discussion_r2202688724
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paru/package.nix b/pkgs/by-name/pa/paru/package.nix
> @@ -8,26 +8,21 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-VFIeDsIuPbWGf+vio5i8qGUBB+spP/7SwYwmQkMjtL8=";
> +    tag = "v${version}";
> +    hash = "sha256-i99f2ngYhfVCKpImJ8L7u2T2FgOt7Chp8DHDbrNh1kw=";
>    };
>  
> -  cargoPatches = [
> -    ./cargo-lock.patch

Ah indeed, thanks for observing that.
