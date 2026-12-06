From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop deprecated Yubico packages
Date: Sun, 06 Dec 2026 21:37:20 +0000
Message-ID: <414651.c7465408180@nixpkgs.nixlore.dev>
In-Reply-To: <414651@nixpkgs.nixlore.dev>
References: <414651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414651#issuecomment-7465408180
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this today. Happy to see that there is already a tracking issue for dropping these packages :)

I opened #598472 to move the udev rules. I have `yubikey-personalization` also still have in my `services.udev.packages`in order to get the new yubikey-manager package to work.
