From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: fix dependencies
Date: Sat, 22 Mar 2025 15:55:17 +0000
Message-ID: <392101.c2745330717@nixpkgs.nixlore.dev>
In-Reply-To: <392101@nixpkgs.nixlore.dev>
References: <392101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392101#issuecomment-2745330717
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was already present under its non-alias alias `mpeg2dec`, I just decided to move to the canonical name. If we remove it it seems people will no longer be able to play MPEG-2 files; however I have no idea how common they are.

it seems to be a dependency in gstreamer too, which impacts significantly more builds than just vlc. I wanted to drop it from there too, but i do not have any numbers about how common mpeg 1/2 is (libmpeg2 does both MPEG-1 and MPEG-2). If you just cleaned up the naming of the lib, that is fine by me, didn't catch that :+1:
