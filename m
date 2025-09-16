From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ludusavi v0.21.0 requires setting ICED_BACKEND variable to tiny-skia in order to function/Vulkan support is broken
Date: Tue, 16 Sep 2025 00:43:14 +0000
Message-ID: <273626.c3294450659@nixpkgs.nixlore.dev>
In-Reply-To: <273626@nixpkgs.nixlore.dev>
References: <273626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273626#issuecomment-3294450659
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here and using `WGPU_POWER_PREF=high` worked.
