From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rfmakecloud: 0.0.18 -> 0.0.21
Date: Tue, 19 Nov 2024 08:40:06 +0000
Message-ID: <356963.c2485043484@nixpkgs.nixlore.dev>
In-Reply-To: <356963@nixpkgs.nixlore.dev>
References: <356963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356963#issuecomment-2485043484
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It's very nice to have a test.

Yeah, always hard for me to test new packages on my machine as it's a pain to replace the running service, it'd be great if we could trust the test.

I only check account creation/login for now, ideally we'd need to have a minimal "pre-existing directory" and verify we can still fetch a pdf from the new server with that but I don't konw how to embed non-trivial test data in nixos tests and I've already spent more time than I should have on this.

The other thing is that the auto-update script doesn't seem to be able to handle rmfakecloud (maybe because the ui is split in a different nix file, or it just doesn't handle yarn?), so we don't get automatic PRs; I'm not quite sure what to do about that but I've subscribed for rmfakecloud updates now so if it's just running a command a couple of times a year I can probably keep doing it.
