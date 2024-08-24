From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tvheadend,antennas}: drop
Date: Sat, 24 Aug 2024 15:38:58 +0000
Message-ID: <336395.c2308433801@nixpkgs.nixlore.dev>
In-Reply-To: <336395@nixpkgs.nixlore.dev>
References: <336395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336395#issuecomment-2308433801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response, @Gooxey. Overlaying your own package should continue to work even after this PR, although you’d have to copy the NixOS module into your configuration if you use that. I packaged the Git version in https://github.com/NixOS/nixpkgs/pull/332259; if you managed to recreate that with an overlay I’d say you’re qualified to maintain it, but obviously there’s no obligation to :)

Honestly, I would be happy to just merge the update I wrote and leave the package without a maintainer for now, which I assume would make things easier for you in general, but I need someone who knows the software well enough to explain what the backwards incompatibility compared to 4.2 is and how difficult migration would be for users. If you can comment on that it’d be very helpful, as the upstream warnings about “no direct upgrade path from v4.2 to v4.3/v4.4” and the comment in https://github.com/NixOS/nixpkgs/pull/168620 saying “Updating to latest master (aka v4.3) will break configs of most people using v4.2” concern me that it would break as many people’s setups as just removing it for being unmaintained would.
