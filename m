From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Thu, 19 Oct 2023 21:25:38 +0000
Message-ID: <261889.rc1366130341@nixpkgs.nixlore.dev>
In-Reply-To: <261889.rc1366077014@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev> <261889.rc1366077014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#discussion_r1366130341
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncat/package.nix b/pkgs/by-name/sy/syncat/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-9DqdAcCfebCQwgF5R5ZXaO5Y7uNnNyHznQG7BgIKgYo=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl libgit2 ];
> +
> +  doCheck = false;

But I can just remove it if you think it is incorrect to disable it?
