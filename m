From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_lqx
Date: Mon, 13 May 2024 14:34:07 +0000
Message-ID: <311365.c2107774814@nixpkgs.nixlore.dev>
In-Reply-To: <311365@nixpkgs.nixlore.dev>
References: <311365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311365#issuecomment-2107774814
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd. It seems like Nix tried to use zstd instead of lz4. That's not what's supposed to happen at all, as it's declared to use lz4 in the source file as seen here:
![image](https://github.com/NixOS/nixpkgs/assets/42114389/70569c78-e3f4-4143-9a50-f6b2d39845f2)

Did you do any modifications to the kernel in your configuration?
