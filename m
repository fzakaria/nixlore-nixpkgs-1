From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pan: 0.158 -> 0.162
Date: Wed, 21 May 2025 08:04:55 +0000
Message-ID: <409192.rc2099639084@nixpkgs.nixlore.dev>
In-Reply-To: <409192.patch.522d23c200cb@nixpkgs.nixlore.dev>
References: <409192@nixpkgs.nixlore.dev> <409192.patch.522d23c200cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409192#discussion_r2099639084
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pan/package.nix b/pkgs/by-name/pa/pan/package.nix
> @@ -50,37 +50,34 @@ stdenv.mkDerivation rec {
> [...]
>      description = "GTK-based Usenet newsreader good at both text and binaries";
>      mainProgram = "pan";
> -    homepage = "http://pan.rebelbase.com/";
> -    maintainers = with maintainers; [ aleksana ];
> -    platforms = platforms.linux;
> -    license = with licenses; [
> +    homepage = "http://pan.rebelbase.com";
> +    maintainers = with lib.maintainers; [ aleksana ];

Please add yourself to maintainers
