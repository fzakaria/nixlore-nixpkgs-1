From: "SpikeHD" <SpikeHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues with `cinny` and `cinny-desktop`
Date: Mon, 16 Sep 2024 18:21:57 +0000
Message-ID: <283756.c2353605017@nixpkgs.nixlore.dev>
In-Reply-To: <283756@nixpkgs.nixlore.dev>
References: <283756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283756#issuecomment-2353605017
X-GitHub-Login: SpikeHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `AcceleratedSurfaceDMABuf was unable to construct a complete framebuffer`, you can try running with `WEBKIT_DISABLE_DMABUF_RENDERER=1` as well:

* https://github.com/SpikeHD/Dorion/issues/237#issuecomment-2155324300
* https://github.com/tauri-apps/tauri/issues/9304#issuecomment-2028409103
