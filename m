From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuki: init at 0-unstable-2021-07-02
Date: Mon, 15 Jul 2024 08:16:36 +0000
Message-ID: <325611.rc1677460790@nixpkgs.nixlore.dev>
In-Reply-To: <325611@nixpkgs.nixlore.dev>
References: <325611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325611#discussion_r1677460790
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azuki-b/package.nix b/pkgs/by-name/az/azuki-b/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    install -Dm644 azukifont${downloadVersion}/*.ttf -t $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://azukifont.com/font/azuki.html";
> +    description = "Azuki Monospace Font Bold with Emoji";

missing `license`
