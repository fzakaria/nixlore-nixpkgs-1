From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Mon, 26 Feb 2024 12:02:48 +0000
Message-ID: <286071.c1963985882@nixpkgs.nixlore.dev>
In-Reply-To: <286071@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#issuecomment-1963985882
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah well, typically my biggest issue with reformats are these complications.

Well, I usually cite my own work on rewording Emacs expression: it is hard, complicated and annoying, but someone somehow will need to do it someday.

> sometimes bugs sneak into the rewrite

Well, I usually cite my own work on rewording Emacs expression: it undercovered a sneaky bug where an attribute was set to `null` even when it was required.

>  So I often have a dilemma whether the (arguably) better formatting is worth that.

Well, I usually cite my own work on rewording Emacs expression: it pays on the long run.

> I wonder if we can get this to be rebuild-0. That would make merging it much easier.

The `lib.meson*` functions do some type checking. Maybe it will trigger rebuilds since they are not equivalent to a raw `-Doption=value`.
