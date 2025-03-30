From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Sun, 30 Mar 2025 21:40:03 +0000
Message-ID: <389933.rc2020259145@nixpkgs.nixlore.dev>
In-Reply-To: <389933.rc2020197518@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.rc2020197518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r2020259145
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +    meson
> +    ninja
> +    rustc
> +    cargo
> +    clang
> +    libclang

*sigh* I am so sorry, for making silly mistakes.
I have updated the code again
