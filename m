From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quran-companion: init at 1.3.2
Date: Mon, 06 Jan 2025 18:14:37 +0000
Message-ID: <369912.rc1904481122@nixpkgs.nixlore.dev>
In-Reply-To: <369912.r2532701157@nixpkgs.nixlore.dev>
References: <369912@nixpkgs.nixlore.dev> <369912.r2532701157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369912#discussion_r1904481122
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quran-companion/default.nix b/pkgs/applications/misc/quran-companion/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "Free and open-source desktop Quran reader and player 💻";
> +    longDescription = ''
> +      Quran Companion is a cross-platform Quran reader/player with
> +      recitation download capabilities, verse highlighting,
> +      resizable quran font, and a variety of tafsir books &
> +      translations
> +    '';
> +    homepage = "https://0xzer0x.github.io/projects/quran-companion/";

```nix
changelog = "https://github.com/0xzer0x/quran-companion/releases/tag/v${finalAttrs.version}";
```
