From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: Drop CLANG_DEFAULT_CXX_STDLIB
Date: Sun, 27 Oct 2024 23:25:38 +0000
Message-ID: <351685.c2440216689@nixpkgs.nixlore.dev>
In-Reply-To: <351685@nixpkgs.nixlore.dev>
References: <351685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351685#issuecomment-2440216689
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it is not obvious to me how it helps rebuilding clang. what scenarios does this cause additional rebuilds? I'd think that dropping the cc-wrapper duplicate would be preferable over dropping properly setting the default at compile time.
> 
> The code removed here gets rid of the only place I can see where the clang derivation varies by targetPlatform.

aren't the build inputs different tho?
[edit] tried a build without the compile flag and observed clang not getting rebuilt.
