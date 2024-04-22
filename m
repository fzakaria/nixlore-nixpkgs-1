From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtklock: 2.1.0 -> 3.0.0; gtk-session-lock: init at 0.2.0
Date: Mon, 22 Apr 2024 15:54:58 +0000
Message-ID: <305361.rc1574999678@nixpkgs.nixlore.dev>
In-Reply-To: <305361.patch.8ff422e5d541@nixpkgs.nixlore.dev>
References: <305361@nixpkgs.nixlore.dev> <305361.patch.8ff422e5d541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305361#discussion_r1574999678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-session-lock/package.nix b/pkgs/by-name/gt/gtk-session-lock/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  doCheck = false;
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "A library to use GTK 3 to build screen lockers using ext-session-lock-v1 protocol";
> +    homepage = "https://github.com/Cu3PO42/gtk-session-lock";
> +    # The author stated "GTK Session Lock is licensed under the GNU General

That comment means this license is gpl3Plus.
