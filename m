From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjfx{11,17,21,22}: pin to FFmpeg 6
Date: Thu, 01 Aug 2024 13:57:04 +0000
Message-ID: <331522.c2263142388@nixpkgs.nixlore.dev>
In-Reply-To: <331522@nixpkgs.nixlore.dev>
References: <331522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331522#issuecomment-2263142388
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was really easy to backport the FFmpeg 6 patch to OpenJFX 11 and 17, given that upstream already did the hard work for the FFmpeg 5 one, so I just did that. I have no idea if it’s actually necessary or not, but it should put to rest any potential concerns. I might not be so merciful when the time comes to drop FFmpeg 6, though :)

I’m running the builds again now but this should be good to go after https://github.com/NixOS/nixpkgs/pull/331514 is merged. Though, of course, it would be good if someone could try to actually run some JavaFX thing and see how it goes.
