From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Fri, 05 Apr 2024 12:18:02 +0000
Message-ID: <301780.c2039652421@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#issuecomment-2039652421
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: https://github.com/NixOS/nixpkgs/blob/534ff282fc62dddb26aaa16ae34e3ba8ac045b2d/pkgs/by-name/lo/local-ai/package.nix#L22-L26 probably can be relaxed based on `stdenv.hostPlatform`
