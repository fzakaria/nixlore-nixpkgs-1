From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotlight-downloader: init at 1.5.0
Date: Thu, 28 Nov 2024 07:40:14 +0000
Message-ID: <351095.rc1861649521@nixpkgs.nixlore.dev>
In-Reply-To: <351095.patch.bdc67dec2470@nixpkgs.nixlore.dev>
References: <351095@nixpkgs.nixlore.dev> <351095.patch.bdc67dec2470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351095#discussion_r1861649521
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotlight-downloader/package.nix b/pkgs/by-name/sp/spotlight-downloader/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Retrieve Windows Spotlight images from the Microsoft Spotlight API";
> +    license = lib.licenses.cddl;
> +    maintainers = with lib.maintainers; [ ulysseszhan ];
> +    homepage = "https://github.com/ORelio/Spotlight-Downloader";
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    mainProgram = "SpotlightDownloader";
```
LGTM otherwise
