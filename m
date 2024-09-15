From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Sun, 15 Sep 2024 11:27:25 +0000
Message-ID: <341095.r2305340633@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#pullrequestreview-2305340633
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is quite amazing. Thanks a bunch.

I see two things that must to be done here:

1. We need a written record of Valve approving us to package SteamVR using `patchelf`. This doesn't need to be formal but some record we can point at to say "We're allowed to do this.". Precedent: https://github.com/NixOS/nixpkgs/blob/137213042e4368e31c3f0cbcd06247ef6ad28a5d/pkgs/applications/networking/instant-messengers/teamspeak/client.nix#L123-L156
2. There needs to be documentation on the update procedure or, even better, an automatic updater.
