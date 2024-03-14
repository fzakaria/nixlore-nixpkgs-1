From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Thu, 14 Mar 2024 00:19:47 +0000
Message-ID: <287914.c1996174162@nixpkgs.nixlore.dev>
In-Reply-To: <287914@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#issuecomment-1996174162
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To sum up:

- The ROCm support is currently enabled but untested.
- The `requiredSystemFeatures`-based device tests are, afaik, unconventional and hand't been explicitly approved by anyone, but I consider them harmless and useful.
- The OpenCL and CUDA functionality have been verified using the upstream pytest suites.
- IIRC the patches should be mostly upstreamable?
