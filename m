From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Sat, 07 Dec 2024 11:29:43 +0000
Message-ID: <286140.c2525079036@nixpkgs.nixlore.dev>
In-Reply-To: <286140@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#issuecomment-2525079036
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring that `hostId` is cased incorrectly, shouldn’t this key be named `machineID` since *ID* (all capital letters) is the standard abbreviation[^1][^2][^3][^4][^5][^6] for “identifier” (& seen the comments above it)? [Id](https://en.wikipedia.org/wiki/Id,_ego_and_superego#Id) is the weird pseudo-psychology thing.

[^1]: https://www.merriam-webster.com/dictionary/id#dictionary-entry-3-anchor
[^2]: https://www.oed.com/search/dictionary/?scope=Entries&q=ID&tl=true#id_n4
[^3]: https://dictionary.cambridge.org/dictionary/english/id#cald4-2
[^4]: https://www.ahdictionary.com/word/search.html?q=ID&submit.x=0&submit.y=0#I5017600
[^5]: https://www.ldoceonline.com/dictionary/id#id__2
[^6]: https://en.wiktionary.org/wiki/ID#English
