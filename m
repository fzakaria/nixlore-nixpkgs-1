From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: keep unsupported attributes, mark unsupported, explain why
Date: Fri, 24 Nov 2023 16:49:59 +0000
Message-ID: <266475.c1825913591@nixpkgs.nixlore.dev>
In-Reply-To: <266475@nixpkgs.nixlore.dev>
References: <266475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266475#issuecomment-1825913591
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had `torchvision` to even evaluate in https://github.com/NixOS/nixpkgs/pull/269639 because of https://github.com/NixOS/nixpkgs/blob/6fb31ec5f6b62e498aedb43f371d45075139ce06/pkgs/development/libraries/science/math/tensorrt/extension.nix#L27-L29, even though `torch`/`torchvision` doesn't actually use `tensorrt` by default.

I'm pretty sure `throw` is not the tool we need
