From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Fri, 04 Apr 2025 17:28:47 +0000
Message-ID: <344875.c2779351766@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2779351766
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RohanHart hmm it doesn't work for me, I get a blank window and these messages (NixOS 24.11 x86_64)

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:RohanHart/nixpkgs/c8ca3e52102e50654ac9439b92d397cc1d57b94b#aws-workspaces
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Failed to create GBM device for DRM node: /dev/dri/renderD128: No such file or directory
Failed to get GBM device
Failed to get GBM device
Failed to get GBM device
Failed to get GBM device
Failed to get GBM device
Failed to get GBM device
Failed to get GBM device
Failed to get GBM device
```
