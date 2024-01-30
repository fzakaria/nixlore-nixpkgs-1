From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.13 -> 0.1.15
Date: Tue, 30 Jan 2024 16:30:40 +0000
Message-ID: <282358.c1917430442@nixpkgs.nixlore.dev>
In-Reply-To: <282358@nixpkgs.nixlore.dev>
References: <282358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282358#issuecomment-1917430442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds good, anyway this PR should target staging.

Done:
- Made so that building `pydantic-settings` doesn't require `pytest-examples` (and thus neither `ruff`) but `pydantic-settings.passthru.tests` does.
- Now targeting `staging`
