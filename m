From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fotema
Date: Wed, 11 Dec 2024 21:58:26 +0000
Message-ID: <364318.c2537280996@nixpkgs.nixlore.dev>
In-Reply-To: <364318@nixpkgs.nixlore.dev>
References: <364318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364318#issuecomment-2537280996
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't quite figure out how to compile this right now since this depends on the `ort` crate, which by default automatically downloads binaries for you and has to be disabled manually. I don't think Cargo allows you to disable default features of a dependency of a dependency, so this has to be patched upstream.
