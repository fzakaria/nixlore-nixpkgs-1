From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Fri, 09 Feb 2024 18:39:23 +0000
Message-ID: <284996.rc1484679875@nixpkgs.nixlore.dev>
In-Reply-To: <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev> <284996.patch.23d9bb208d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#discussion_r1484679875
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ondsel/package.nix b/pkgs/by-name/on/ondsel/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    x86_64-linux = "Linux-x86_64.AppImage";
> +    # aarch64-linux = "Linux-aarch64.AppImage";
> +    # x86_64-darwin = "macOS-intel-x86_64.dmg";
> +    # aarch64-darwin = "macOS-apple-silicon-arm64.dmg";
> +  }.${system} or throwSystem;
> +
> +  src = fetchurl {
> +    # TODO: integrate version rest...

This todo message isn't very clear. Maybe you could elaborate?
