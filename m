From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost-desktop: 5.9.0 -> 5.10.2; build from source
Date: Sun, 12 Jan 2025 12:03:35 +0000
Message-ID: <370210.rc1912435266@nixpkgs.nixlore.dev>
In-Reply-To: <370210.rc1912426572@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev> <370210.rc1912426572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210#discussion_r1912435266
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
> @@ -1,76 +1,100 @@
> [...]
> -      "aarch64-linux"
> +    changelog = "https://github.com/mattermost/desktop/releases/tag/${src.tag}";
> +    license = lib.licenses.asl20;
> +    platforms = electron.meta.platforms;
> +    maintainers = with lib.maintainers; [
> +      joko
> +      liff
>      ];

Commits split harder. The update script doesn’t work on the binary package, so no point in separating that.
