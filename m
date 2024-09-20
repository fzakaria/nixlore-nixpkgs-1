From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brlaser: switch to more-maintained upstream, same as Fedora
Date: Fri, 20 Sep 2024 20:18:51 +0000
Message-ID: <342800.c2364557923@nixpkgs.nixlore.dev>
In-Reply-To: <342800@nixpkgs.nixlore.dev>
References: <342800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342800#issuecomment-2364557923
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully this is correct now. Apologies for the many force pushes (including the one's after this comment), but I had to amend the second commit and then squash the first commit because it somehow became duplicated during cherry-picking. This final state should be the right one, now.

I did add a second commit, because I realized that I would have to add the extra supported printers from upstream into the list, and then the list would be way too long to display in the package info. I decided to refer to the supported printers in this more concise way instead. Hope that's ok!
