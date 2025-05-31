From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: PRIME offloading: Explain how to run Xorg on Intel
Date: Sat, 31 May 2025 11:57:29 +0000
Message-ID: <412648.rc2117751311@nixpkgs.nixlore.dev>
In-Reply-To: <412648.patch.dad944248a7e@nixpkgs.nixlore.dev>
References: <412648@nixpkgs.nixlore.dev> <412648.patch.dad944248a7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412648#discussion_r2117751311
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -460,10 +472,29 @@ in
>            #   "nvidia" driver.
>            # - Add the AllowEmptyInitialConfiguration option to the Screen section for the
>            #   "nvidia" driver, in order to allow the X server to start without any outputs.
> -          # - Add a separate Device section for the Intel GPU, using the "modesetting"
> -          #   driver and with the configured BusID.
> -          # - OR add a separate Device section for the AMD APU, using the "amdgpu"
> -          #   driver and with the configures BusID.
> +          # - Ad the `BusID`s to the configuration of the iGPU `Device` sections.

```suggestion
          # - Add the `BusID`s to the configuration of the iGPU `Device` sections.
```

Isn't there a `d` missing?
