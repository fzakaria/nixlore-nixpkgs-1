From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-viewer: init at 1.11.0
Date: Tue, 29 Apr 2025 08:14:06 +0000
Message-ID: <402503.rc2065759976@nixpkgs.nixlore.dev>
In-Reply-To: <402503.rc2064645560@nixpkgs.nixlore.dev>
References: <402503@nixpkgs.nixlore.dev> <402503.rc2064645560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402503#discussion_r2065759976
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slint-viewer/package.nix b/pkgs/by-name/sl/slint-viewer/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Viewer for .slint files from the Slint Project";
> +    mainProgram = "slint-viewer";
> +    homepage = "https://crates.io/crates/slint-viewer";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Oh, I didn't know nix would package anything at all for windows. Thanks for the suggestion.
