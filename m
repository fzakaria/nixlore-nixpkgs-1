From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beatsabermodmanager: add desktop files
Date: Wed, 02 Oct 2024 19:51:54 +0000
Message-ID: <345883.c2389556962@nixpkgs.nixlore.dev>
In-Reply-To: <345883@nixpkgs.nixlore.dev>
References: <345883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345883#issuecomment-2389556962
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm not actually sure of the merits of generating those desktop files in the derivation. It introduces a manual update step if the generated desktop files are ever modified or new schemes are added upstream.

Note that those effects are due to us needing to define the desktop files ourselves. If upstream were to provide them as static assets, we wouldn't have that problem. That's what I'm suggesting us do.

In fact, if you can PR that to upstream, they're probably going to accept it. (Though it may take a while.)

> The top-level desktop file & icon are still valuable to have though, and make more sense to define on the nixpkgs side.

Sure.
