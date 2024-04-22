From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libcxx: Fix FreeBSD build
Date: Mon, 22 Apr 2024 14:31:17 +0000
Message-ID: <305408.c2069670966@nixpkgs.nixlore.dev>
In-Reply-To: <305408@nixpkgs.nixlore.dev>
References: <305408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305408#issuecomment-2069670966
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghostofannalee Even if libc++ 12 puts it in `$out`, Nix will move it to `$dev` in the fixup stage. So I think we can just fix this by moving it to `$dev` earlier.
