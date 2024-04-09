From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smassh: init at 3.1.3
Date: Tue, 09 Apr 2024 06:23:31 +0000
Message-ID: <302618.rc1556989967@nixpkgs.nixlore.dev>
In-Reply-To: <302618.patch.5dccc92115d4@nixpkgs.nixlore.dev>
References: <302618@nixpkgs.nixlore.dev> <302618.patch.5dccc92115d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302618#discussion_r1556989967
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smassh/package.nix b/pkgs/by-name/sm/smassh/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    command = "HOME=$(mktemp -d) smassh --version";
> +  };
> +
> +  meta = with lib; {
> +    description = "a TUI based typing test application inspired by MonkeyType";
> +    homepage = "https://github.com/kraanzu/smassh";
> +    changelog = "https://github.com/kraanzu/smassh/blob/main/CHANGELOG.md";
> +    license = licenses.gpl3;

The licenses should be either gpl3Plus or gpl3Only depending on which one matches.

gpl3 is deprecated. See [https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206)
