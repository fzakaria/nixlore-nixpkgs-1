From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 28 Jan 2024 11:01:27 +0000
Message-ID: <284010.rc1468820988@nixpkgs.nixlore.dev>
In-Reply-To: <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1468820988
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  meta = with lib; {
> +    description = "A high-performance, multiplayer code editor from the creators of Atom and Tree-sitter";
> +    homepage = "https://zed.dev";
> +    changelog = "https://github.com/zed-industries/zed/releases/tag/v${version}";
> +    license = with licenses; [ asl20 agpl3Only gpl3Only ];
> +    maintainers = with maintainers; [ GaetanLepage ];
> +    mainProgram = "zed";
> +    platforms = platforms.darwin;

I'd add a reference to https://github.com/zed-industries/zed/issues/5395 here so if anyone looks into this they know why it's marked as darwin-only and can have a look at any potential progress on the Linux version.
