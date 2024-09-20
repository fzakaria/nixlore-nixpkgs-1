From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mypy fails to find/use types-Markdown package
Date: Fri, 20 Sep 2024 10:05:34 +0000
Message-ID: <341205.c2363351284@nixpkgs.nixlore.dev>
In-Reply-To: <341205@nixpkgs.nixlore.dev>
References: <341205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341205#issuecomment-2363351284
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having done some more digging, I'm going to close this; I think it's an artefact of how Nix handles `PYTHONPATH` that's much more general than this one problem. Installing `mypy` within the venv using `pip`, rather than installing it using Nix, seems to work as expected.
