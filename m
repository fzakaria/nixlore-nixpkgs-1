From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.8 -> 4.4.0
Date: Tue, 24 Jun 2025 21:05:50 +0000
Message-ID: <414502.c3001860279@nixpkgs.nixlore.dev>
In-Reply-To: <414502@nixpkgs.nixlore.dev>
References: <414502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414502#issuecomment-3001860279
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or `services.mastodon.environments` to avoid changing the current settings.

> The referrer could just be set using `services.mastodon.extraConfig.ALLOW_REFERRER_ORIGIN = true`. I know this is true for a lot of other settings that we already have dedicated options for, but I'm really skeptical of adding even more abstractions to the Mastodon configuration interface.

Then the presence of such a parameter can only be found out from the mastodon documentation.
