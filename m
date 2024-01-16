From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakersafetyd: init at 0.1.9
Date: Tue, 16 Jan 2024 12:25:16 +0000
Message-ID: <281305.rc1453357006@nixpkgs.nixlore.dev>
In-Reply-To: <281305.rc1453351249@nixpkgs.nixlore.dev>
References: <281305@nixpkgs.nixlore.dev> <281305.rc1453351249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281305#discussion_r1453357006
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  installFlags = [
> +    "BINDIR=$(out)/bin"
> +    "UNITDIR=$(out)/lib/systemd/system"
> +    "UDEVDIR=$(out)/lib/udev/rules.d"
> +    "SHAREDIR=$(out)/share"
> +    "TMPFILESDIR=$(out)/lib/tmpfiles.d"
> +    "VARDIR=$(PWD)" # creating files in /var does not make sense in a nix package

Done
