From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlrc: init at 1.7.1
Date: Tue, 14 Nov 2023 17:19:08 +0000
Message-ID: <265908.rc1392956156@nixpkgs.nixlore.dev>
In-Reply-To: <265908.rc1392764789@nixpkgs.nixlore.dev>
References: <265908@nixpkgs.nixlore.dev> <265908.rc1392764789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265908#discussion_r1392956156
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrc/package.nix b/pkgs/by-name/tl/tlrc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --fish $releaseDir/build/tlrc-*/out/tldr.fish
> +  '';
> +
> +  meta = with lib; {
> +    description = "Official tldr client written in Rust";
> +    homepage = "https://github.com/tldr-pages/tlrc";
> +    changelog = "https://github.com/tldr-pages/tlrc/releases/tag/v${version}";
> +    license = licenses.mit;

Not sure but it makes it easier to edit if there are multiple licenses down the line. I won't be mad if you don't change it, just my preference ;)
