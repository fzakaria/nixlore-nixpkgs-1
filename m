From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: init at 0.2.2
Date: Fri, 08 Mar 2024 20:25:36 +0000
Message-ID: <292581.rc1518258282@nixpkgs.nixlore.dev>
In-Reply-To: <292581.rc1513433267@nixpkgs.nixlore.dev>
References: <292581@nixpkgs.nixlore.dev> <292581.rc1513433267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292581#discussion_r1518258282
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabird/package.nix b/pkgs/by-name/se/seabird/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    hash = "sha256-wEZS5wOiSaCJ5jEx5tfp6QxY0SgwP5e7MV+iqekHmPY=";
> +  };
> +
> +  vendorHash = "sha256-z9l6g5NkAErRQo8oiqwKG9ssm8K2S+eSZBD0w4kO3kc=";
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    glib

`glib` and `glibc` are very different, though.
