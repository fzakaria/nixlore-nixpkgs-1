From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: init at 3.0.41
Date: Sun, 26 Jan 2025 17:23:08 +0000
Message-ID: <368948.rc1929824945@nixpkgs.nixlore.dev>
In-Reply-To: <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
References: <368948@nixpkgs.nixlore.dev> <368948.patch.fb5b073ea014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368948#discussion_r1929824945
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    downloadPage = "https://github.com/FilenCloudDienste/filen-desktop/releases/";
> +    description = "Filen Desktop Client for Linux";
> +    longDescription = ''
> +      Encrypted Cloud Storage built for your Desktop.
> +      Sync your data, mount network drives, collaborate with others and access files natively — powered by robust encryption and seamless integration.
> +    '';
> +    mainProgram = "filen-desktop";
> +    platforms = platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
For some reason aarch64-linux is only packaged as RPM.
