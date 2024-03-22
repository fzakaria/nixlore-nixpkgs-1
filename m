From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csdevkit: init at 1.4.28
Date: Fri, 22 Mar 2024 19:03:01 +0000
Message-ID: <295101.rc1536064504@nixpkgs.nixlore.dev>
In-Reply-To: <295101.rc1534415209@nixpkgs.nixlore.dev>
References: <295101@nixpkgs.nixlore.dev> <295101.rc1534415209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295101#discussion_r1536064504
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    '')
> +    extInfo.binaries));
> +
> +  meta = {
> +    description = "Official C# extension from Microsoft";
> +    license = lib.licenses.unfree;
> +    maintainers = [ lib.maintainers.ggg ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

My bad, forgot to `git add`
