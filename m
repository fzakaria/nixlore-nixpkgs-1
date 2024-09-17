From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.*: Add devExtraCmakeFlags parameter
Date: Tue, 17 Sep 2024 04:34:37 +0000
Message-ID: <342040.c2354486734@nixpkgs.nixlore.dev>
In-Reply-To: <342040@nixpkgs.nixlore.dev>
References: <342040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342040#issuecomment-2354486734
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> This is useful in development for experimenting with the effect of various flags, hence the chosen name `devCmakeFlags`.

`globalCmakeFlags`? idk. i am neutral-negative on the change. as it is a no-op my preference is to usually delete code that does nothing. though, i haven't touched then llvm stuff in some time so if this change makes life easier for further llvm work it seems positive.
