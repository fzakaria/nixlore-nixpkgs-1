From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ludusavi v0.21.0 requires setting ICED_BACKEND variable to tiny-skia in order to function/Vulkan support is broken
Date: Wed, 07 May 2025 03:47:05 +0000
Message-ID: <273626.c2856937926@nixpkgs.nixlore.dev>
In-Reply-To: <273626@nixpkgs.nixlore.dev>
References: <273626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273626#issuecomment-2856937926
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does setting the `WGPU_POWER_PREF` environment variable to `high` work for you? I'm planning to make that enabled by default in the next release.

Yes, it works for me!
