From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumpifs: init at 0-unstable-2020-05-07
Date: Wed, 13 Nov 2024 09:07:21 +0000
Message-ID: <348768.rc1839792636@nixpkgs.nixlore.dev>
In-Reply-To: <348768.rc1839786143@nixpkgs.nixlore.dev>
References: <348768@nixpkgs.nixlore.dev> <348768.rc1839786143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348768#discussion_r1839792636
X-GitHub-Login: KSJ2000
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

I added myself in unyaffs pull request. After it is merged, the others should be good as well.
