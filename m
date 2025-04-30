From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sherlock-launcher: init at 0.1.10
Date: Wed, 30 Apr 2025 12:50:22 +0000
Message-ID: <403004.rc2068600786@nixpkgs.nixlore.dev>
In-Reply-To: <403004.rc2068352092@nixpkgs.nixlore.dev>
References: <403004@nixpkgs.nixlore.dev> <403004.rc2068352092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403004#discussion_r2068600786
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherlock-launcher/package.nix b/pkgs/by-name/sh/sherlock-launcher/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cargoHash = "sha256-053x0ChpE5MCYKzW/nJ29LzGnMgut2RLgb5KkTF17Vc=";
> +
> +  meta = with lib; {
> +    description = "Lightweight and efficient application launcher for Wayland built with Rust and GTK4";
> +    homepage = "https://github.com/Skxxtz/sherlock";
> +    license = licenses.cc-by-nc-40;
> +    mainProgram = "sherlock";
> +    maintainers = with maintainers; [ agvantibo ];

Yeah, I have two other pending pr's that add me as a maintainer to the list, guess it wouldn't hurt to `cherry-pick` the commit onto there too and just delete it elsewhere when one of my requests goes through
