From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 22:19:48 +0000
Message-ID: <392471.c2749527887@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#issuecomment-2749527887
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that's fair.. but, they weren't really overrides in the same sense as the others in that file. They were just plugin definitions that weren't part of an update script generating them and are built from existing derivations. I can put a note in docs when we solidify naming / locations.

Right in that case, it's a better to have them in separate files since they were not overrides. Thanks for the cleanup.
