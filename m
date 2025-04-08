From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Tue, 08 Apr 2025 08:47:16 +0000
Message-ID: <395817.c2785700027@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2785700027
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the hell? Merged over an outstanding package maintainer objection, with concerns dismissed, bold statements like "We can't make the usage of our cosmic packages on other distributions a priority at the moment." with no justification and that contradict established Nixpkgs norms, and claims that "no one explaining why this is necessary." when a discussion about why it's necessary is ongoing.  I am reverting.  I agree that the module shouldn't require building cosmic-comp, but we can do that without sacrificing the experience for people trying out cosmic-comp in a nix-shell or using it on another distro.  This was not okay.
