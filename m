From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pytensor: 2.20.0 -> 2.22.1, python311Packages.pymc: 5.15.0 -> 5.15.1
Date: Tue, 14 May 2024 12:48:31 +0000
Message-ID: <311646.c2110144495@nixpkgs.nixlore.dev>
In-Reply-To: <311646@nixpkgs.nixlore.dev>
References: <311646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311646#issuecomment-2110144495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest `pymc` (5.15.0, the one we have in nixpkgs currently) is not compatible with this version of `pytensor`.
```
Checking runtime dependencies for pymc-5.15.0-py3-none-any.whl
  - pytensor<2.21,>=2.20 not satisfied by version 2.21.0
```
Let's hold this PR for now.
