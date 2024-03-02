From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sat, 02 Mar 2024 22:00:08 +0000
Message-ID: <284010.rc1510083002@nixpkgs.nixlore.dev>
In-Reply-To: <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1510083002
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +  meta = with lib; {
> +    description = "A high-performance, multiplayer code editor from the creators of Atom and Tree-sitter";
> +    homepage = "https://zed.dev";
> +    changelog = "https://github.com/zed-industries/zed/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ GaetanLepage niklaskorz ];
> +    mainProgram = "zed";
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.darwin;
```
