From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: init at unstable-2023-02-21
Date: Mon, 20 May 2024 12:52:49 +0000
Message-ID: <286973.rc1606742560@nixpkgs.nixlore.dev>
In-Reply-To: <286973.rc1606487394@nixpkgs.nixlore.dev>
References: <286973@nixpkgs.nixlore.dev> <286973.rc1606487394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286973#discussion_r1606742560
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

You're right, sorry. For some reason I thought I found the clause while writing #299208 but it looks like I was mistaken.
