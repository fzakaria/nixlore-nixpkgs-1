From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Sat, 18 May 2024 17:48:46 +0000
Message-ID: <265128.c2118899457@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-2118899457
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I lost my own thread, but I guess basically you're saying the reason `jack.pc` isn't provided in the pipewire package is because in order for everything to be compatible the expectation is to link to `libjack2` then use `pw-jack` on systems that use pipewire.
