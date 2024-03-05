From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-cmd: init at 0.17.4
Date: Tue, 05 Mar 2024 21:37:13 +0000
Message-ID: <291665.rc1513529780@nixpkgs.nixlore.dev>
In-Reply-To: <291665.patch.8f02dc336ad2@nixpkgs.nixlore.dev>
References: <291665@nixpkgs.nixlore.dev> <291665.patch.8f02dc336ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291665#discussion_r1513529780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obs-cmd/package.nix b/pkgs/by-name/ob/obs-cmd/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  cargoHash = "sha256-AQRjZH3WhZXU6NhDSCv4/HWz5un1nFtuzWPYSJA9XaE=";
> +
> +  meta = with lib; {
> +    description = "A minimal CLI to control OBS Studio via obs-websocket.";
> +    longDescription = ''
> +      obs-cmd is an OBS Studio CLI for obs-websocket v5, the current obs-studio implementation.
> +    '';

```suggestion
    description = "Minimal CLI to control OBS Studio via obs-websocket";
```
the long description is just a copy of the short one
