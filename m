From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Sun, 31 Mar 2024 22:13:28 +0000
Message-ID: <281975.c2028929928@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-2028929928
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can add that to #300561 but I'm not really sure how. Do we have a "installNotes" for meta or something?

i'm not sure offhand where the appropriate place to put this is. i'd like to see the package handle installing and enabling the service, but that's probably not realistic (e.g. what if it's being installed with home-manager, etc). perhaps just writing it in `description` or `longDescription`? i've seen these sorts of notes in other packages, at least, so it's not strictly a bad idea.

i can send a PR up later after noodling it a bit, if you haven't already gotten around to it.
