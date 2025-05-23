From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucida-downloader: init at 0.2.0
Date: Fri, 23 May 2025 05:34:58 +0000
Message-ID: <409561.rc2103836452@nixpkgs.nixlore.dev>
In-Reply-To: <409561.rc2103688571@nixpkgs.nixlore.dev>
References: <409561@nixpkgs.nixlore.dev> <409561.rc2103688571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409561#discussion_r2103836452
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "Multithreaded client for downloading music for free with lucida";
> +    homepage = "https://github.com/jelni/lucida-downloader";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "lucida";
> +    maintainers = with lib.maintainers; [
> +      surfaceflinger
> +    ];
> +    platforms = lib.platforms.linux;

How can I know without darwin machine? Unless I should be adding it everywhere blindly
