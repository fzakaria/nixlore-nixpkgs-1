From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.anywidget: unbreak tests
Date: Mon, 28 Apr 2025 23:35:15 +0000
Message-ID: <402644.r2801310930@nixpkgs.nixlore.dev>
In-Reply-To: <402644@nixpkgs.nixlore.dev>
References: <402644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402644#pullrequestreview-2801310930
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff lgtm, maybe could also add a fix for theses skipped tests too?
```
anywidget> SKIPPED [1] tests/test_descriptor.py:251: could not import 'pydantic': No module named 'pydantic'
anywidget> SKIPPED [1] tests/test_descriptor.py:277: could not import 'msgspec': No module named 'msgspec'
```

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
