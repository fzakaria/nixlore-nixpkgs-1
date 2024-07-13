From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kryptor: init at 4.1.0
Date: Sat, 13 Jul 2024 03:08:08 +0000
Message-ID: <326334.rc1676695791@nixpkgs.nixlore.dev>
In-Reply-To: <326334.patch.1367eddc54ad@nixpkgs.nixlore.dev>
References: <326334@nixpkgs.nixlore.dev> <326334.patch.1367eddc54ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326334#discussion_r1676695791
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/deps.nix b/pkgs/by-name/kr/kryptor/deps.nix
> @@ -0,0 +1,9 @@
> +{ fetchNuGet }: [
> +  (fetchNuGet { pname = "Geralt"; version = "3.0.1"; hash = "sha256-jNiRhjqY4juSR68zHfkW+IKnnq2qXlXi3hXZrPyRlps="; })
> +  (fetchNuGet { pname = "libsodium"; version = "1.0.19"; hash = "sha256-EXeaeLf3kpeFw5ecr/D/hZbOdSH+t518pV6HwOxc8ec="; })

Doesn't libsodium include a native binary in it?
Don't we need to run patchelf on it to ensure it works properly?
