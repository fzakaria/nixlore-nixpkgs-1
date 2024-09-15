From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.sentence-transformers: 2.7.0 -> 3.1.0
Date: Sun, 15 Sep 2024 14:07:57 +0000
Message-ID: <341872.c2351609238@nixpkgs.nixlore.dev>
In-Reply-To: <341872@nixpkgs.nixlore.dev>
References: <341872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341872#issuecomment-2351609238
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you are still missing a (test) dependency:
```
ModuleNotFoundError: No module named 'datasets'
```
