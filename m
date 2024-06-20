From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/amdgpu: change default opencl runtime
Date: Thu, 20 Jun 2024 17:15:17 +0000
Message-ID: <321297.c2181172917@nixpkgs.nixlore.dev>
In-Reply-To: <321297@nixpkgs.nixlore.dev>
References: <321297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321297#issuecomment-2181172917
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The WHAT. RADV is absolutely not experimental, and even AMD recommends you use it. It's also shipping on literally every Steam Deck.

Ah, my knowledge is maybe outdated ish, ~but I did saw some benchmarks online where AMDVLK performed better long ago.~

> This goes far beyond my comfort zone. Do you mind taking this pull request over? I can close this. I don't own any AMD GPU at all.

I agree with the option of selecting a backend. Though I'll let K900 review this further and defer to their judgement.
