From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Thu, 28 Dec 2023 16:50:00 +0000
Message-ID: <274479.c1871338193@nixpkgs.nixlore.dev>
In-Reply-To: <274479@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#issuecomment-1871338193
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's basically just changing the semantics of `"all"` where `["all" "zink" "d3d12"]` would be the upstream semantics?

I'd generally lean towards sticking with upstream semantics since that is much easier to discover and follow when reading the derivation.
