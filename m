From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-hyprcursor: init at 0-unstable-2024-09-20
Date: Sun, 13 Jul 2025 23:37:20 +0000
Message-ID: <405422.rc2203627952@nixpkgs.nixlore.dev>
In-Reply-To: <405422.rc2184245516@nixpkgs.nixlore.dev>
References: <405422@nixpkgs.nixlore.dev> <405422.rc2184245516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405422#discussion_r2203627952
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimix-hyprcursor/package.nix b/pkgs/by-name/vi/vimix-hyprcursor/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "Vimix theme for Hyprcursor";
> +    homepage = "https://github.com/BlackFuffey/vimix-hyprcursor";
> +    license = lib.licenses.gpl3Only;

Ah yes, when I noticed that I opened an issue to make sure the license of upstream was respected. I'll update this shortly to the compliant commit!
