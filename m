From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JACK applications can no longer connect to pipewire with JACK support
Date: Sat, 18 May 2024 17:24:56 +0000
Message-ID: <265128.c2118887238@nixpkgs.nixlore.dev>
In-Reply-To: <265128@nixpkgs.nixlore.dev>
References: <265128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265128#issuecomment-2118887238
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly unrelated, but should the pipewire package package `jack.pc`? I think several other distros do that.

I'm working with an app with `buildInputs = [ libjack2 ]` but at runtime it needs to load the pipewire equivalent.  Using `pw-jack` probably works, but it would be simpler to have it just link pipewire (if I understand the situation correctly).
