From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: 2.16 -> 3.0.0
Date: Sat, 11 Jan 2025 13:32:35 +0000
Message-ID: <366136.c2585270870@nixpkgs.nixlore.dev>
In-Reply-To: <366136@nixpkgs.nixlore.dev>
References: <366136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366136#issuecomment-2585270870
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bird 3.0.1 and 2.16.1 got published yesterday. :)

I've created #372920 to bump bird 2. Currently i'm leaning towards introducing bird 3 as a separate package. No specific reason, just that i think a routing deamon is quite a central piece of software in a network and with both versions beeing supported we might as well have both.
But personally i don't think i'll need it. So if there are other, stronger, opinions i don't think i've got good arguments to keep both and would be okay with just updating from 2 to 3.

What i definitely would like to see is dealing with idea behind #366190 (don't has to the that particular PR) before version 3 is introduced.
Hoewer, if we go with two packages and bird3 as the new default (which it probably should be?) it might make sense to combine the intoduction of version 3 with the renaming of the options so that there is a fast cut.
