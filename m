From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] junest: init at 7.4.8
Date: Wed, 24 Apr 2024 06:38:11 +0000
Message-ID: <305418.rc1577346369@nixpkgs.nixlore.dev>
In-Reply-To: <305418.r2018971216@nixpkgs.nixlore.dev>
References: <305418@nixpkgs.nixlore.dev> <305418.r2018971216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305418#discussion_r1577346369
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/junest/default.nix b/pkgs/os-specific/linux/junest/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Arch distro that runs on top of another without root";
> +    homepage = "https://github.com/fsquillace/junest";
> +    license = lib.licenses.gpl3;
> +    mainProgram = "junest";
> +    maintainers = with lib.maintainers; [ jdev082 ];

I don't see you actually in the maintainers list, so you'll have to add yourself there as well, https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
