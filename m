From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Thu, 19 Oct 2023 21:27:48 +0000
Message-ID: <261889.rc1366136834@nixpkgs.nixlore.dev>
In-Reply-To: <261889.rc1366077014@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev> <261889.rc1366077014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#discussion_r1366136834
X-GitHub-Login: h7x4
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

~Right! If the author of the package ever chooses to make any tests, we'll probably want to reenable them. Maybe you could add a comment saying you disabled them because there were no tests at the time of creating the package?~ or just follow eclairevoyant's advice
