From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textpieces: 3.4.1 -> 4.0.6, refactor
Date: Wed, 29 May 2024 15:50:23 +0000
Message-ID: <315651.rc1619125556@nixpkgs.nixlore.dev>
In-Reply-To: <315651.patch.f1e5059633bf@nixpkgs.nixlore.dev>
References: <315651@nixpkgs.nixlore.dev> <315651.patch.f1e5059633bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315651#discussion_r1619125556
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textpieces/package.nix b/pkgs/by-name/te/textpieces/package.nix
> @@ -1,86 +1,67 @@
> [...]
>      longDescription = "A small tool for quick text transformations such as checksums, encoding, decoding and so on.";
> -    homepage = "https://github.com/liferooter/textpieces";
> -    license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ zendo ];
> +    homepage = "https://gitlab.com/liferooter/textpieces";
> +    mainProgram = "textpieces";
> +    license = lib.licenses.gpl3Only;

Still listed as or-later https://gitlab.com/liferooter/textpieces/-/blob/5acecd73996488d7292bebbabf6771696d91e6bc/meson.build#L10
