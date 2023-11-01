From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel compute-runtime (Intel GPU driver)
Date: Wed, 01 Nov 2023 16:54:22 +0000
Message-ID: <264522.c1789309789@nixpkgs.nixlore.dev>
In-Reply-To: <264522@nixpkgs.nixlore.dev>
References: <264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264522#issuecomment-1789309789
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cyberavater i have a tigerlake laptop, no arc graphics, but to my knowledge all you also need is:
intel-media-sdk
intel-media-driver (both are for media acceleration)

Also, IDK how the thing is on arc graphics and up, but you might need the i915.enable_guc=3 kernel boot parameter to enable the HuC which enables the media engine fully.
