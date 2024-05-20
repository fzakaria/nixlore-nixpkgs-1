From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: init at unstable-2023-02-21
Date: Mon, 20 May 2024 09:13:23 +0000
Message-ID: <286973.rc1606487394@nixpkgs.nixlore.dev>
In-Reply-To: <286973.patch.c84f56805c73@nixpkgs.nixlore.dev>
References: <286973@nixpkgs.nixlore.dev> <286973.patch.c84f56805c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286973#discussion_r1606487394
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/clight-gui.nix b/pkgs/applications/misc/clight/clight-gui.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +
> +  sourceRoot = "${src.name}/src";
> +
> +  meta = with lib; {
> +    description = "Qt GUI for clight";
> +    homepage = "https://github.com/nullobsi/clight-gui";
> +    license = licenses.gpl3Only;

Looking at the code, this should be gpl3Plus
