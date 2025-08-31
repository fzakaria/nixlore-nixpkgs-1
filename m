From: "Hans-enditle" <Hans-enditle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mypy fails to find/use types-Markdown package
Date: Sun, 31 Aug 2025 12:57:54 +0000
Message-ID: <341205.c3240128948@nixpkgs.nixlore.dev>
In-Reply-To: <341205@nixpkgs.nixlore.dev>
References: <341205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341205#issuecomment-3240128948
X-GitHub-Login: Hans-enditle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to let you know, that there may be more to this, as I am experiencing `mypy` not seeing the typing stubs for `Markdown` (`types-Markdown` package) even outside of anything Nix, and even when installing the typing stubs in the same virtual environment as `mypy` and `Markdown`. Seems to be either about `mypy` or `types-Markdown`.

* `types-Markdown == 3.8.0.20250809`
* `Markdown == 3.8.2`
* `mypy == 1.17.1`

This means, that the issue here is not in the right place and possibly should be raised elsewhere.

EDIT: I was wrong. Made a mistake somewhere and it is actually working.
