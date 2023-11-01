From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC can't find libstdc++ headers when cross-compiling back to same platform
Date: Wed, 01 Nov 2023 18:49:57 +0000
Message-ID: <264865.c1789478802@nixpkgs.nixlore.dev>
In-Reply-To: <264865@nixpkgs.nixlore.dev>
References: <264865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264865#issuecomment-1789478802
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested myself by overriding GCC with a new preFixup phase that moves the `x86_64-unknown-linux-gnu/include/c++` directory back to `include/c++` and now compiling a toy Hello World C++ program works. However there are other sub-folders in the `x86_64-unknown-linux-gnu` folder and I don't know if any of that stuff is a problem too.
