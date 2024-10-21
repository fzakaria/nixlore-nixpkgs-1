From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspector: init at 0.2.0
Date: Mon, 21 Oct 2024 10:29:54 +0000
Message-ID: <349656.rc1808508435@nixpkgs.nixlore.dev>
In-Reply-To: <349656.rc1808407426@nixpkgs.nixlore.dev>
References: <349656@nixpkgs.nixlore.dev> <349656.rc1808407426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349656#discussion_r1808508435
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/Nokse22/inspector";
> +    description = "A Gtk4 Libadwaita wrapper for various system info cli commands";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    mainProgram = "inspector";
> +    maintainers = with maintainers; [ mksafavi ];
> +  };

I keep forgetting about this :)
