From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Sun, 12 May 2024 19:54:29 +0000
Message-ID: <310975.rc1597704148@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.450bd294f993@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.450bd294f993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1597704148
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dronecan-gui-tool/package.nix b/pkgs/by-name/dr/dronecan-gui-tool/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';
> +
> +  meta = {
> +    description = "DroneCAN GUI Tool is a cross-platform free open source application for DroneCAN bus management and diagnostics";

https://nixos.org/manual/nixpkgs/stable/#var-meta-description

```suggestion
    description = "Application for DroneCAN bus management and diagnostics";
```
