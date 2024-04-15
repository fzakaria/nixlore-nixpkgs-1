From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add mdDoc back in to provide proper warning; set explicit timeline for removal
Date: Mon, 15 Apr 2024 16:14:36 +0000
Message-ID: <304277.c2057233599@nixpkgs.nixlore.dev>
In-Reply-To: <304277@nixpkgs.nixlore.dev>
References: <304277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304277#issuecomment-2057233599
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean we should move the impl from `options.nix` to `deprecated.nix` as well?

I think so? After that, pulling that impl into options.nix through `inherit (lib.misc) mdDoc` or similar. For some reason, the filename is `deprecated.nix` but the exported name is `misc`. 🤔 

Personally I'm fine to merge as-is, just putting the thought out there about the general "how do things in `lib` get deprecated?" question.
