From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: init at 0.3.0
Date: Thu, 05 Jun 2025 19:43:45 +0000
Message-ID: <406393.rc2130065786@nixpkgs.nixlore.dev>
In-Reply-To: <406393.rc2126435140@nixpkgs.nixlore.dev>
References: <406393@nixpkgs.nixlore.dev> <406393.rc2126435140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406393#discussion_r2130065786
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  makeWrapper,
> +  testers,
> +  libpulseaudio,
> +  dotool,
> +  voxinput,
> +}:
> +
> +buildGoModule rec {

done, thanks
