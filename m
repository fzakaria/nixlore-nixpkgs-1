From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: does not work with datacenter driver
Date: Sun, 13 Apr 2025 20:54:08 +0000
Message-ID: <397065.c2800119796@nixpkgs.nixlore.dev>
In-Reply-To: <397065@nixpkgs.nixlore.dev>
References: <397065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397065#issuecomment-2800119796
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved out of draft the version bump for nvidia-container-toolkit at https://github.com/NixOS/nixpkgs/pull/367769.

Can you try that version @yellowhat? I doubt it will improve the situation, since it looks you are missing NVML.

We need to figure out the right way to use the `nvidia-ctk cdi generate` with the right flags/environment so that it works with the datacenter drivers... I don't have access to such an environment so I cannot help that much here.
