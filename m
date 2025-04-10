From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_12.digimend
Date: Thu, 10 Apr 2025 08:22:11 +0000
Message-ID: <363873.c2791955065@nixpkgs.nixlore.dev>
In-Reply-To: <363873@nixpkgs.nixlore.dev>
References: <363873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363873#issuecomment-2791955065
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... although, that gave me the idea to just patch and build the hid-uclogic module out of tree. i don't know how cursed it is but here, it does seem to work: https://github.com/dramforever/config/commit/b7ccb688829745b2e993153846f69b28865e3752#diff-1793ae0624995cc5460c37588debda79651f3ad754a1400edfca2295e14d25bf
