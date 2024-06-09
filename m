From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Sun, 09 Jun 2024 19:54:06 +0000
Message-ID: <318511.r2106356146@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#pullrequestreview-2106356146
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We shouldn't.

* * *

The only citation for *Vicuna* as such in the Wikipedia article is:

> The spelling vicuña is not even mentioned in some dictionaries, for example the [Macmillan Dictionary](https://www.macmillandictionary.com/dictionary/british/vicuna?q=vicu%C3%B1a).

With the broken link as shared. No web archive of the page exists.

The deficiencies of some arbitrary English language dictionaries shouldn't be used as an excuse to not use the correct name for the thing. 

* * *

Now, about bugs from elsewhere. The lack of preparation from other projects for valid text strings as arbitrary input is not our bug.

This is not only valid Unicode text (encoded as UTF-8), the character isn't even "special" in many ways since it was even in [CP437](https://en.wikipedia.org/wiki/Code_page_437).

Here it is in DOS 4.01:

![image](https://github.com/NixOS/nixpkgs/assets/132835/2c7d9dad-9fc6-4c5f-8b74-e8c8311e3923)

If some software is less well internationalized and localizable than an IBM PC with a DOS from the mid 80s, the problem is not NixOS.
