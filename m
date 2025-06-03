From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 03 Jun 2025 03:17:28 +0000
Message-ID: <387072.c2933239677@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2933239677
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q2: If it exists, then do we stick to 50/72 guideline or something else?
> \- @ booxter _at https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2860952420_

* 50 in subject line becomes very restrictive when adhering to the conventional commit's syntax:

    ```
    type(scope): Subject [...]
    ```
* i think vim uses 52, and i read elsewhere about 52 too.
* speaking from observation on personal projects too, at times it becomes very HARD to further compress the message from 52 chars.

[chist]: https://github.com/NixOS/nixpkgs/commits/master/?after=b89155042cb8b6a4042ee4812e8a359da1eee37d+34

checking the [commit history of this nixpkgs repo][chist], as this repo mostly deals with package changes, the neither the conventional commit syntax, nor char limit would be applicable to huge majority of commits.

https://github.com/NixOS/nixpkgs/blob/38c16df09c0f3f94dd4f9a1daeb28dfa5233da39/CONTRIBUTING.md?plain=1#L508-L512

----

[sent-per-line]: https://asciidoctor.org/docs/asciidoc-recommended-practices/#one-sentence-per-line "AsciiDoc Recommended Practices | Asciidoctor"

<strike>for docs (at least newer changes), should [ventillated prose AKA _sentence per line_][sent-per-line] be adopted?  this makes citing & browsing docs source much much easier & pleasant.</strike>

EDIT: it is documented, & i guessed it too while reading javascript readme, but reading the above CONTRIBUTING.md source, i thought maybe it was coincidence.

https://github.com/NixOS/nixpkgs/blob/04cfe8c59f7d855893092f28f23066a339128002/doc/README.md?plain=1#L207
