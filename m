From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 08 Mar 2024 23:43:15 +0000
Message-ID: <293838.c1986572071@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-1986572071
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> same logic can be applied to say that meta.downloadPage and meta.changelog shouldn't exist.

`meta.downloadPage` is useful when the download page is wildly different from the homepage.
That's useful for automated scripts.

`meta.changelog` has useful info for package maintainers.

A pointer for an eye-candy webpage showing the files unpacked in the CVS? This is just eyecandy.

And the CVS itself is useful for those who want to contribute or hack with the project themselves.
For a package maintainer, this is just `downloadPage`, albeit it is not an adequate name.

> project homepages are usually designed for users, not developers

Yep.
Convince them we programmers are more important than those mere users...
