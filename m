From: "PixelSergey" <PixelSergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meow: init at 2.1.3
Date: Mon, 16 Sep 2024 16:14:17 +0000
Message-ID: <342323.rc1761450602@nixpkgs.nixlore.dev>
In-Reply-To: <342323.rc1761427230@nixpkgs.nixlore.dev>
References: <342323@nixpkgs.nixlore.dev> <342323.rc1761427230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342323#discussion_r1761450602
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

Omg thanks, I was pulling my hair out cause I couldn't get `postInstall` to work. This works now :D
Fixed in [aa95961](https://github.com/NixOS/nixpkgs/pull/342323/commits/aa959610a8058a2abcdd74d9bf4ef8d75a3a9b28)
