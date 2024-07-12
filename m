From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Fri, 12 Jul 2024 09:36:26 +0000
Message-ID: <324585.rc1675592075@nixpkgs.nixlore.dev>
In-Reply-To: <324585.patch.cddf0244b34d@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev> <324585.patch.cddf0244b34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#discussion_r1675592075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -0,0 +1,43 @@
> [...]
> +    programs.gpu-screen-recorder = {
> +      package = lib.mkPackageOption pkgs "gpu-screen-recorder" {};
> +
> +      wrapCapabilities = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Generate setcap wrappers.

```suggestion
          Wether to generate setcap wrappers.
```
