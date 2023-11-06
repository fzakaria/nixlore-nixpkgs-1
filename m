From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vintage story fails to capture mouse on wayland
Date: Mon, 06 Nov 2023 10:10:12 +0000
Message-ID: <265817.c1794482821@nixpkgs.nixlore.dev>
In-Reply-To: <265817@nixpkgs.nixlore.dev>
References: <265817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265817#issuecomment-1794482821
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a slight temporary remedy, I suggest enabling direct mouse mode in the settings to alleviate the jerky camera movement. This should(TM) make the experience at least playable.

As far as I can tell, from cursory testing, the cursor is constrained to the game window, but just isn't hidden or zeroed (at least in Hyprland)
This should be working correctly (constrained and hidden) in most games since Hyprland v0.30.0.

I'm unsure if Vintagestory actually natively supports Wayland, hence why it runs in an xwayland window, but this may be why Anego Studios and/or user reports says it supports wayland.
In any case I personally can't seem to get it to run natively in wayland.
If anyone can report if they have vintagestory running natively in wayland to prove me wrong that would be handy in redirecting my debugging
