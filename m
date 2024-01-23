From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use new tmpfiles API
Date: Tue, 23 Jan 2024 20:54:41 +0000
Message-ID: <280373.r1839899167@nixpkgs.nixlore.dev>
In-Reply-To: <280373@nixpkgs.nixlore.dev>
References: <280373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280373#pullrequestreview-1839899167
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

One nit, otherwise LGTM.

And a question: are we settling on `10-<service-name>` as the default name to use for the settings file? I'm not sure what the split is currently, nixpkgs-wide (between numbered prefix and bare service name), but that seems to go _somewhat_ against the spirit of just using the NixOS module system IMO (since it implies that overriding the _files_ through lexical order is expected).

Anyway, I haven't really seen anybody argue for one or the other yet: I'm just curious if there was some conversation about that point I might have missed.
