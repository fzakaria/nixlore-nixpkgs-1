From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Mon, 03 Jun 2024 19:00:12 +0000
Message-ID: <300749.rc1624914981@nixpkgs.nixlore.dev>
In-Reply-To: <300749.patch.55fcb611f471@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev> <300749.patch.55fcb611f471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#discussion_r1624914981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photini/package.nix b/pkgs/by-name/ph/photini/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/jim-easterbrook/Photini";
> +    changelog = "https://photini.readthedocs.io/en/release-${version}/misc/changelog.html";
> +    description = "An easy to use digital photograph metadata (Exif, IPTC, XMP) editing application";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ zebreus ];
> +    mainProgram = "photini";
> +    platforms = platforms.all;

```suggestion
```
