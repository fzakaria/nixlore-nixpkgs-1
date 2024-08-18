From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: update darwin support patch to 11.5.0
Date: Sun, 18 Aug 2024 09:20:11 +0000
Message-ID: <335554.c2295190926@nixpkgs.nixlore.dev>
In-Reply-To: <335554@nixpkgs.nixlore.dev>
References: <335554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335554#issuecomment-2295190926
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re breakage

on master x86_64-darwin builds for me 
```
uname -a
Darwin admins-iMac-Pro.local 22.6.0 Darwin Kernel Version 22.6.0: Mon Apr 22 20:54:28 PDT 2024; root:xnu-8796.141.3.705.2~1/RELEASE_X86_64 x86_64
admins-iMac-Pro:nixpkgs admin$ nix-build -A gcc11
/nix/store/mwayysnr1af7lg8snb9q48z0vb2a0inx-gcc-wrapper-11.5.0

```

@gen740 can you provide more info re failure ? and if this PR fixes issue
