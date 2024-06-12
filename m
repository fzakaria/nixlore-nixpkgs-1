From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: init at 0.12.2
Date: Wed, 12 Jun 2024 10:24:40 +0000
Message-ID: <318101.rc1636210720@nixpkgs.nixlore.dev>
In-Reply-To: <318101.rc1633292339@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev> <318101.rc1633292339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101#discussion_r1636210720
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +  meta = {
> +    description = "Git client for simultaneous branches on top of your existing workflow";
> +    homepage = "https://gitbutler.com";
> +    changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${version}";
> +    mainProgram = "git-butler";
> +    license = lib.licenses.fsl11Mit;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Oh, i didn't think of that, that's something new for me thx
