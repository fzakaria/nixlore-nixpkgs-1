From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yarg: remove nose and modernize
Date: Sun, 14 Jul 2024 20:00:02 +0000
Message-ID: <327170.c2227467245@nixpkgs.nixlore.dev>
In-Reply-To: <327170@nixpkgs.nixlore.dev>
References: <327170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327170#issuecomment-2227467245
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like upstream still claims a nose dependency in `requirements-test.txt`, `tox.ini`, and `runtests.py` – I guess it’s vestigal and pytest can handle the orchestration, if you’re sure that the same tests are being run as before this change?

yes, the same tests are still being run, using pytest's nose compatibility layer.
