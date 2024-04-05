From: "xiro-codes" <xiro-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warp terminal wayland
Date: Fri, 05 Apr 2024 23:02:04 +0000
Message-ID: <301902.c2040742063@nixpkgs.nixlore.dev>
In-Reply-To: <301902@nixpkgs.nixlore.dev>
References: <301902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301902#issuecomment-2040742063
X-GitHub-Login: xiro-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.warp.dev/help/known-issues 
Environmental Variables

Prefix warp-terminal with the variables (multiple can be used), and once you confirm they work, export them in your .profile/.zprofile to load on startup:

Default to Wayland: WARP_ENABLE_WAYLAND=1

Set Default GPU: e.g. MESA_D3D12_DEFAULT_ADAPTER_NAME=NVIDIA

Set Graphics APIs: e.g. WGPU_BACKEND=gl
