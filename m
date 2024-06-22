From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.buildGoModule requires go to be built
Date: Sat, 22 Jun 2024 02:53:55 +0000
Message-ID: <264775.c2183724362@nixpkgs.nixlore.dev>
In-Reply-To: <264775@nixpkgs.nixlore.dev>
References: <264775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264775#issuecomment-2183724362
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross configs only have a very limited subset of packages built for them, that's intended. I don't think this policy will change any time soon due to unreasonable resource usage required to enable this rather niche use-case.
