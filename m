From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.nvidia-container-toolkit: Missing nvidia_icd.json in docker
Date: Fri, 25 Apr 2025 13:49:08 +0000
Message-ID: <383085.c2830492449@nixpkgs.nixlore.dev>
In-Reply-To: <383085@nixpkgs.nixlore.dev>
References: <383085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383085#issuecomment-2830492449
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, is this still an issue?

```
❯ docker run --device=nvidia.com/gpu=all --rm -it ubuntu:latest cat /run/opengl-driver/share/vulkan/icd.d/nvidia_icd.x86_64.json
{
    "file_format_version" : "1.0.1",
    "ICD": {
        "library_path": "/nix/store/mxw3np2rwjrr62h0rzd123d0ldj3n29q-nvidia-x11-570.133.07-6.12.23/lib/libGLX_nvidia.so.0",
        "api_version" : "1.4.303"
    }
}
```
