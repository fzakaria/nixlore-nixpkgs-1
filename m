From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: init at unstable-2023-02-21
Date: Wed, 07 Feb 2024 12:22:32 +0000
Message-ID: <286973.rc1481391202@nixpkgs.nixlore.dev>
In-Reply-To: <286973.patch.c84f56805c73@nixpkgs.nixlore.dev>
References: <286973@nixpkgs.nixlore.dev> <286973.patch.c84f56805c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286973#discussion_r1481391202
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/clight-gui.nix b/pkgs/applications/misc/clight/clight-gui.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Qt GUI for clight";
> +    homepage = "https://github.com/nullobsi/clight-gui";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];
> +    mainProgram = "clight-gui";
> +    platforms = platforms.all;

Does it work on MacOS?
