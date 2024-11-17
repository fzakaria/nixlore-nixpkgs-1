From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Init: chromium-bin
Date: Sun, 17 Nov 2024 15:55:47 +0000
Message-ID: <324701.rc1845496390@nixpkgs.nixlore.dev>
In-Reply-To: <324701.patch.ee482c089a30@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev> <324701.patch.ee482c089a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701#discussion_r1845496390
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out/bin" "$out/Applications"
> +    mv -t "$out/Applications/" "Chromium.app/"
> +    makeWrapper "$out/Applications/Chromium.app/Contents/MacOS/Chromium" "$out/bin/${pname}"
> +  '';
> +
> +  meta = {
> +    description = "An open source web browser from Google (binary release)";

```suggestion
    description = "Open source web browser from Google (binary release)";
```
