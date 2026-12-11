From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slippi-launcher: init at 2.15.2
Date: Fri, 11 Dec 2026 11:47:37 +0000
Message-ID: <600345.rc4887227100@nixpkgs.nixlore.dev>
In-Reply-To: <600345.rc4883344188@nixpkgs.nixlore.dev>
References: <600345@nixpkgs.nixlore.dev> <600345.rc4883344188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600345#discussion_r4887227100
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slippi-launcher/package.nix b/pkgs/by-name/sl/slippi-launcher/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = "The Slippi Launcher acts as a one stop shop for everything Slippi related. It handles updating Slippi Dolphin, playing Slippi Online, launching and analyzing replays, and more";
> +    homepage = "https://slippi.gg";
> +    downloadPage = "https://github.com/project-slippi/slippi-launcher";
> +    changelog = "https://github.com/project-slippi/slippi-launcher/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ andrewfield ];
> +    mainProgram = "slippi-launcher";
> +    platforms = [ "x86_64-linux" ];

I thought this was simpler and it has this in manual but sure I changed it.
