From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_compat: automatically discover libnvrm* on jetsons
Date: Tue, 19 Dec 2023 18:43:20 +0000
Message-ID: <273389.c1863300207@nixpkgs.nixlore.dev>
In-Reply-To: <273389@nixpkgs.nixlore.dev>
References: <273389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273389#issuecomment-1863300207
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper approach (a la https://github.com/numtide/nix-gl-host/pull/10) is preferable because if/when NVidia changes `libnvrm*`'s dependencies we can just update the wrapper, without rebuilding anything in Nixpkgs
