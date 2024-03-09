From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: init at 0.2.2
Date: Sat, 09 Mar 2024 10:40:23 +0000
Message-ID: <292581.rc1518552349@nixpkgs.nixlore.dev>
In-Reply-To: <292581.rc1513433267@nixpkgs.nixlore.dev>
References: <292581@nixpkgs.nixlore.dev> <292581.rc1513433267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292581#discussion_r1518552349
X-GitHub-Login: nicolas-goudry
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

:facepalm: What a dummy… Thanks for pointing this out!
