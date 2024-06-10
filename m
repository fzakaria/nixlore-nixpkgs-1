From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-awatcher: init at 0.2.7
Date: Mon, 10 Jun 2024 17:12:35 +0000
Message-ID: <315864.rc1633580035@nixpkgs.nixlore.dev>
In-Reply-To: <315864.patch.c96c1c39723c@nixpkgs.nixlore.dev>
References: <315864@nixpkgs.nixlore.dev> <315864.patch.c96c1c39723c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315864#discussion_r1633580035
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-awatcher/package.nix b/pkgs/by-name/aw/aw-awatcher/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = {
> +    description = "Activity and idle watchers";
> +    homepage = "https://github.com/2e3s/awatcher";
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ bhasher ];
> +    mainProgram = "awatcher";
> +    platforms = lib.platforms.linux;

am not sure if we need to mark it as broken on `darwin` if we already exclude it here. but specifying `linux` as the only supported platform, should be enough
