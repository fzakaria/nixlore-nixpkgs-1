From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Fri, 27 Dec 2024 23:26:47 +0000
Message-ID: <368672.c2564090264@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2564090264
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that `nix build github:NixOS/nixpkgs/e0464e47880a69896f0fb1810f00e0de469f770a#rocmPackages.llvm.libc
` builds fine. So the latest commits messed something up and possibly more.
