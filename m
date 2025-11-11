From: "mtkennerly" <mtkennerly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ludusavi v0.21.0 requires setting ICED_BACKEND variable to tiny-skia in order to function/Vulkan support is broken
Date: Tue, 11 Nov 2025 00:24:58 +0000
Message-ID: <273626.c3514461093@nixpkgs.nixlore.dev>
In-Reply-To: <273626@nixpkgs.nixlore.dev>
References: <273626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273626#issuecomment-3514461093
X-GitHub-Login: mtkennerly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ludusavi v0.30.0 now automatically sets `WGPU_POWER_PREF=high`. I'm sure this won't fix it on all systems, but hopefully it will help!
