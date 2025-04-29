From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.anywidget: unbreak tests
Date: Tue, 29 Apr 2025 13:46:24 +0000
Message-ID: <402644.c2838991141@nixpkgs.nixlore.dev>
In-Reply-To: <402644@nixpkgs.nixlore.dev>
References: <402644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402644#issuecomment-2838991141
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff lgtm, maybe could also add a fix for theses skipped tests too?
> 
> ```
> anywidget> SKIPPED [1] tests/test_descriptor.py:251: could not import 'pydantic': No module named 'pydantic'
> anywidget> SKIPPED [1] tests/test_descriptor.py:277: could not import 'msgspec': No module named 'msgspec'
> ```

Added `pydantic`, but omitted `msgspec` on the grounds that it's a somewhat obscure package to depend on for a single optional test?
