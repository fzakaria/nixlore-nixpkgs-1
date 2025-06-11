From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-handler: init at 0.3.16
Date: Wed, 11 Jun 2025 05:14:32 +0000
Message-ID: <414920.rc2139211279@nixpkgs.nixlore.dev>
In-Reply-To: <414920.patch.80f7a889ec92@nixpkgs.nixlore.dev>
References: <414920@nixpkgs.nixlore.dev> <414920.patch.80f7a889ec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414920#discussion_r2139211279
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +          mpv
> +          yt-dlp
> +        ]
> +      }
> +  '';
> +
> +  meta = {
> +    description = "Play website videos and songs with mpv & yt-dlp.";

```suggestion
    description = "Play website videos and songs with mpv & yt-dlp";
```
