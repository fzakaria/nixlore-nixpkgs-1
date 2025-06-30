From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 09:02:35 +0000
Message-ID: <421185.rc2174585276@nixpkgs.nixlore.dev>
In-Reply-To: <421185.patch.aadf162b280a@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev> <421185.patch.aadf162b280a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#discussion_r2174585276
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -1,300 +1,143 @@
> [...]
> -      fi
> -      logo_output_prefix="$out/share/icons/hicolor"
> -      logo_output_path="$logo_output_prefix/''${icon_size}x''${icon_size}/apps"
> -      mkdir -p "$logo_output_path"
> -      mv "$icon_file" "$logo_output_path/microsoft-edge.png"
> -    done
> -
> -    # "--simulate-outdated-no-au" disables auto updates and browser outdated popup

We should not leave this out, since otherwise you keep get annoying popups
