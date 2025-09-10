From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Wed, 10 Sep 2025 01:23:12 +0000
Message-ID: <422792.c3272871197@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3272871197
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on my machine with Niri using proprietary nvidia drivers (RTX2080) and it prompts for the password fine. Testing using "op read".

Choice of wayland compositor might be relevant here.
