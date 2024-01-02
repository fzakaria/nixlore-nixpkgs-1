From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo: add isc and bsd1 license and remove sudo license
Date: Tue, 02 Jan 2024 21:53:31 +0000
Message-ID: <278356.c1874611737@nixpkgs.nixlore.dev>
In-Reply-To: <278356@nixpkgs.nixlore.dev>
References: <278356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278356#issuecomment-1874611737
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me whether the "Sponsored in part by the Defense Advanced Research Projects Agency (DARPA) and Air Force Research Laboratory, Air Force Materiel Command, USAF, under agreement number F39502-99-1-0512." part of sudo's license needs to be reproduced in derivative works. If we consider it's part of the "permission notice", then that makes sudo's license an ISC derivative but not strictly speaking ISC. The author does seem to consider it part of the license text, at the very least, since it was reproduced on the Sudo License webpage.

I'm also not seeing any BSD-1-Clause in there, comparing https://spdx.org/licenses/BSD-1-Clause.html with all the license texts listed on https://www.sudo.ws/about/license/ . Can you clarify?
