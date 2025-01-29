From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Wed, 29 Jan 2025 06:25:44 +0000
Message-ID: <375144.c2620814431@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2620814431
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f77d6a81435066245d23962b69f1dde11e0ff010 `python312Packages.langchain: skip bulk update` change broke the  updater eval. Proposed a simple fix as:
- https://github.com/NixOS/nixpkgs/pull/377693
