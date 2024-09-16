From: "PixelSergey" <PixelSergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meow: init at 2.1.3
Date: Mon, 16 Sep 2024 16:05:49 +0000
Message-ID: <342323.rc1761438647@nixpkgs.nixlore.dev>
In-Reply-To: <342323.rc1761427230@nixpkgs.nixlore.dev>
References: <342323@nixpkgs.nixlore.dev> <342323.rc1761427230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342323#discussion_r1761438647
X-GitHub-Login: PixelSergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meow/Cargo.toml.patch b/pkgs/by-name/me/meow/Cargo.toml.patch
> @@ -0,0 +1,5 @@
> +--- a/Cargo.toml
> ++++ b/Cargo.toml
> +@@ -2 +2 @@
> +-name = "meow-cli"
> ++name = "meow"

I want the command-line application to be run using the `meow` command, not using the `meow-cli` command.
I could not find a way to do this without patching the Cargo.toml file; changing it in the original file would not work since the Cargo package name `meow` is already taken and I would not be able to run `cargo publish`.

If you have a better solution to this, I would really appreciate it :)
