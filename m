From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 15:07:53 +0000
Message-ID: <422096.rc2183033452@nixpkgs.nixlore.dev>
In-Reply-To: <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183033452
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "waybar-lyric";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nadim147c";
> +    repo = "waybar-lyric";
> +    rev = "v${version}";

Use tag.
