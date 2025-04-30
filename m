From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sherlock-launcher: init at 0.1.10
Date: Wed, 30 Apr 2025 10:00:34 +0000
Message-ID: <403004.rc2068352092@nixpkgs.nixlore.dev>
In-Reply-To: <403004.patch.61dee0330f46@nixpkgs.nixlore.dev>
References: <403004@nixpkgs.nixlore.dev> <403004.patch.61dee0330f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403004#discussion_r2068352092
X-GitHub-Login: Sigmanificient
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

I see that you have added yourself as maintainer, which is a great thing!
You'll need to declare yourself within the maintainer list for nix to understand it properly (this is why the CI is currently failing)
Can you follow the steps from [How to become a maintainers](https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer) ?
