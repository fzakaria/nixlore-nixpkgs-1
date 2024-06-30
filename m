From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Sun, 30 Jun 2024 19:09:45 +0000
Message-ID: <323397.c2198653966@nixpkgs.nixlore.dev>
In-Reply-To: <323397@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#issuecomment-2198653966
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variable overrides now work as follows:
```
plex-desktop.override{ 
  extraEnv = {
    __NV_PRIME_RENDER_OFFLOAD = 1;
    __NV_PRIME_RENDER_OFFLOAD_PROVIDER = "NVIDIA-G0";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia"
    __VK_LAYER_NV_optimus = "NVIDIA_only"; 
  };
 }
```
