From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: improve networking.wireless.enable description, if possible
Date: Sat, 09 Nov 2024 03:53:04 +0000
Message-ID: <354678.c2466029833@nixpkgs.nixlore.dev>
In-Reply-To: <354678@nixpkgs.nixlore.dev>
References: <354678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354678#issuecomment-2466029833
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And actually, now that I'm looking at the option ```wireless.userControlled.enable``` itself, that's probably not even a great default, as really, what I was wanting at the moment was to simply have the service up and running to be able to bootstrap something as root.  So it's not that I even want to open it up to normal users in a predefined group or some such.  I just need the basic service running like in the installer so I can very simply run wpa_cli as root and add a quick network.

I get that this is all anti-declarative behavior in and of itself.  But I'm still pretty certain we should be trying to improve the user experience here somehow to avoid a rebuild failing to complete simply because a potentially rather common option is enabled by itself (and that's a completely valid use case).
