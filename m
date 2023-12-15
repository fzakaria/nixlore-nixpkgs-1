From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 23.1.7 -> 23.3.1, bump patches
Date: Fri, 15 Dec 2023 15:16:33 +0000
Message-ID: <274177.c1858043550@nixpkgs.nixlore.dev>
In-Reply-To: <274177@nixpkgs.nixlore.dev>
References: <274177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274177#issuecomment-1858043550
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `clinfo` work for anyone else with this PR applied?

It's not showing me any OpenCL platforms and LD_DEBUG=libs tells me
```
/nix/store/ld03l52xq2ssn4x0g5asypsxqls40497-glibc-2.37-8/lib/libc.so.6: error: version lookup error: version `GLIBC_2.38' not found (required by /nix/store/2k95vssfqjrd6m6sgq2s9ls9q9g25kaz-mesa-23.3.1-opencl/lib/libRusticlOpenCL.so) (fatal)
```
but I'm not sure if that is somehow related to my NixOS frankenbuild or actually broken.
