From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sun, 03 Nov 2024 13:14:49 +0000
Message-ID: <325630.rc1826980250@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1826980250
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/otbcli \
> +      --set OTB_INSTALL_DIR "$out" \
> +      --set OTB_APPLICATION_PATH "$out/lib/otb/applications"
> +  '';
> +
> +  meta = {
> +    description = "Orfeo ToolBox";

```suggestion
    description = "Open Source processing of remote sensing images";
```
