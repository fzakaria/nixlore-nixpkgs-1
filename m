From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shiru: init at v6.1.4
Date: Tue, 08 Jul 2025 15:38:28 +0000
Message-ID: <423509.rc2192858238@nixpkgs.nixlore.dev>
In-Reply-To: <423509.patch.a0131886d458@nixpkgs.nixlore.dev>
References: <423509@nixpkgs.nixlore.dev> <423509.patch.a0131886d458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423509#discussion_r2192858238
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shiru/package.nix b/pkgs/applications/video/shiru/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      - Seamless video controls and keyboard shortcuts
> +      - Torrent streaming in real-time
> +      - Discord Rich Presence integration
> +      - Picture-in-Picture mode
> +    '';
> +    homepage = "https://github.com/RockinChaos/Shiru";
> +    changelog = "https://github.com/RockinChaos/Shiru/releases/tag/v${tag}";
> +    license = lib.licenses.gpl3Only;

Also, the project is under a free license, why not build it from source?
