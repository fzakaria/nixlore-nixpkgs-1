From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debsigs: init at 0.2.2
Date: Thu, 15 May 2025 11:46:23 +0000
Message-ID: <407328.rc2090985064@nixpkgs.nixlore.dev>
In-Reply-To: <407328.rc2090979257@nixpkgs.nixlore.dev>
References: <407328@nixpkgs.nixlore.dev> <407328.rc2090979257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407328#discussion_r2090985064
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debsigs/package.nix b/pkgs/by-name/de/debsigs/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Manipulate the cryptographic signatures stored inside a .deb file";
> +    mainProgram = "debsigs";
> +    homepage = "https://gitlab.com/debsigs/debsigs";
> +    changelog = "https://gitlab.com/debsigs/debsigs/-/tags/release/${version}";
> +    license = licenses.gpl2Plus;
> +    platforms = lib.platforms.all;
> +    maintainers = with maintainers; [ usertam ];

Squashed, thanks!
