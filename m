From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.cupy
Date: Wed, 03 Jul 2024 18:29:38 +0000
Message-ID: <324351.c2206953914@nixpkgs.nixlore.dev>
In-Reply-To: <324351@nixpkgs.nixlore.dev>
References: <324351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324351#issuecomment-2206953914
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching cupy to find `libcudart_static.a` in `lib` instead of `lib64` allows the build to proceed, but it still does not succeed in building. I'm getting g++ compilation errors that I don't have context for.
