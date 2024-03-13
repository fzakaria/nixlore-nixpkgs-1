From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Wed, 13 Mar 2024 05:16:22 +0000
Message-ID: <294931.c1993579038@nixpkgs.nixlore.dev>
In-Reply-To: <294931@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#issuecomment-1993579038
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 >   = note: ld: framework not found AppKit

I found these links, but today I have not time to dig further into it. 
* [NixOS Search - Packages - AppKit](https://search.nixos.org/packages?channel=unstable&show=gnustep.base&from=0&size=50&sort=relevance&type=packages&query=AppKit)
* [How to link AppKit framework in rustflags? - help - The Rust Programming Language Forum](https://users.rust-lang.org/t/how-to-link-appkit-framework-in-rustflags/102877)

I have experience with Darwin. Where can I ask? Help is welcome.

BTW: `tpnote` compiles fine on Azure with:
```
             mac-stable:
              imageName: 'macOS-latest'
              rustup_toolchain: stable
              target: 'x86_64-apple-darwin'
```
No idea what is missing here.
