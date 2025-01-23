From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uboot: 2024.10 -> 2025.01
Date: Thu, 23 Jan 2025 02:32:55 +0000
Message-ID: <374482.c2608719954@nixpkgs.nixlore.dev>
In-Reply-To: <374482@nixpkgs.nixlore.dev>
References: <374482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374482#issuecomment-2608719954
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect upstream would be fine with accepting that patch; I can submit it if you want.

I'm lacking knowledge in this field so I'm not sure what other archs are out there. In nixpkgs alone there is `armv6m` in `lib/systems/parse.nix`, we just happen to not build any U-Boot for this target.

If there are a lot of them, a proper fix might need some kind of regex to handle those.
