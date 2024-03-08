From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdownloader: init at 3.17.3
Date: Fri, 08 Mar 2024 14:00:02 +0000
Message-ID: <294059.rc1517752746@nixpkgs.nixlore.dev>
In-Reply-To: <294059.patch.aa45bdd5d6e2@nixpkgs.nixlore.dev>
References: <294059@nixpkgs.nixlore.dev> <294059.patch.aa45bdd5d6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294059#discussion_r1517752746
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    install -Dm444 assets/images/icon.png $out/share/pixmaps/ytdownloader.png
> +    install -Dm444 "${desktopItem}/share/applications/"* -t $out/share/applications
> +  '';
> +
> +  meta = {
> +    description = "A modern GUI video and audio downloader";
> +    homepage = "https://github.com/aandrew-me/ytDownloader";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
