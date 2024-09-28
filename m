From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slskd: 0.21.3 -> 0.21.4
Date: Sat, 28 Sep 2024 08:28:29 +0000
Message-ID: <344958.c2380565734@nixpkgs.nixlore.dev>
In-Reply-To: <344958@nixpkgs.nixlore.dev>
References: <344958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344958#issuecomment-2380565734
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious, why merging the derivations?

It's mainly to simplify the expression, but also make it a bit more efficient by not having basically two versions of the web frontend made during the build (along with the other overhead of a derivation duplicated like fixup phase, stripping, evaluation, etc)
