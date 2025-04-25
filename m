From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.nvidia-container-toolkit: Missing nvidia_icd.json in docker
Date: Fri, 25 Apr 2025 13:51:28 +0000
Message-ID: <383085.c2830498222@nixpkgs.nixlore.dev>
In-Reply-To: <383085@nixpkgs.nixlore.dev>
References: <383085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383085#issuecomment-2830498222
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it requires that file but mapped into `/etc/vulkan/icd.d/nvidia_icd.json`, right?

Can you share more information about why is this needed? You could in theory use https://search.nixos.org/options?channel=24.11&show=hardware.nvidia-container-toolkit.mounts&from=0&size=50&sort=relevance&type=packages&query=nvidia-container-toolkit to map directories in a more manual fashion, but if this is a common use case we can automate this in a better way.
