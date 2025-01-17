From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dxvk_1
Date: Fri, 17 Jan 2025 17:28:20 +0000
Message-ID: <374550.c2598850853@nixpkgs.nixlore.dev>
In-Reply-To: <374550@nixpkgs.nixlore.dev>
References: <374550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374550#issuecomment-2598850853
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> DXVK 1.x upstream only supports Windows. Native support was originally a [fork](https://github.com/misyltoad/dxvk-native) that was merged back into DXVK 2.0.
> 
> Do you need to use the DXVK 1 DLLs with the setup script in Linux? The version used by the `dxvk` package is hardcoded based on platform (2.x for Linux, 1.x for Darwin), but I can open a PR to make it overridable if there’s a need for that.
> 
> If you just need the DLLs without the setup script, you can use `pkgsCross.mingw32.dxvk_1` to build the 32-bit DLLs and `pkgsCross.mingwW64.dxvk_1` to build the 64-bit ones.

Oh, thanks. I just wanted to merge custom DLLs for Steam DXVK, so I can use your pkgsCross settings or just manually download this DLLs: no need for PR.
