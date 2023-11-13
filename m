From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganizing Wayland specific NixOS modules
Date: Mon, 13 Nov 2023 08:08:39 +0000
Message-ID: <267134.c1807640431@nixpkgs.nixlore.dev>
In-Reply-To: <267134@nixpkgs.nixlore.dev>
References: <267134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267134#issuecomment-1807640431
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally think we should go for the second option, and keep the nixos/modules/services/X11 for X11 specific tools, window managers, desktops, etc. and create another folder nixos/modules/services/Wayland for Wayland specific things. This should again be followed when eventually some technology will come and replace Wayland.

I also like this idea. Whilst we're at it I would also appreciate a "6.topic: wayland" issue label for Wayland-specific problems.

> (I saw no guidelines on where to propose something like this, so I hope that this is where it should be, if not please tell me and I can do whatever is needed to this idea looked it)

I think the Discourse might be better: https://discourse.nixos.org/

Btw, the topic has also been previously discussed in: #139984, #102542, #94799, #53394
