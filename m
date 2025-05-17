From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.attrNamesToTrue: unpublish temporarily
Date: Sat, 17 May 2025 16:13:30 +0000
Message-ID: <407572.c2888476255@nixpkgs.nixlore.dev>
In-Reply-To: <407572@nixpkgs.nixlore.dev>
References: <407572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407572#issuecomment-2888476255
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One week for `lib` contributions is pretty short, but we can usually work within that framework by requesting to use `let` bindings as illustrated by this diff.
I believe we normally don't need two months for `lib` changes, but I may well be wrong about this. In this particular case, I lost track of it, not recognizing it as a `lib` PR.

Help with maintenance and/or the maintenance workflow would be appreciated.

For instance, a CI bot that sends a message when a `lib` change is paired with non-`lib` changes would have prevented this situation.
