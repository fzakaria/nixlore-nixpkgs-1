From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumpifs: init at 0-unstable-2020-05-07
Date: Thu, 14 Nov 2024 07:52:16 +0000
Message-ID: <348768.rc1841717457@nixpkgs.nixlore.dev>
In-Reply-To: <348768.rc1839786143@nixpkgs.nixlore.dev>
References: <348768@nixpkgs.nixlore.dev> <348768.rc1839786143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348768#discussion_r1841717457
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpifs/package.nix b/pkgs/by-name/du/dumpifs/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Tool for those who are interested in hacking MIB2 firmware";
> +    homepage = "https://github.com/askac/dumpifs";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ KSJ2000 ];

Added in https://github.com/NixOS/nixpkgs/pull/348979, waiting on [a rebase](https://github.com/NixOS/nixpkgs/pull/348979#issuecomment-2475643855)
