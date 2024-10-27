From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add zh-TW locale
Date: Sun, 27 Oct 2024 16:28:04 +0000
Message-ID: <344294.c2440088084@nixpkgs.nixlore.dev>
In-Reply-To: <344294@nixpkgs.nixlore.dev>
References: <344294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344294#issuecomment-2440088084
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the size of  `lib/libreoffice/help/zh-CN` roughly 35M or roughly 100M?

Anyway, even if it is three times a typical locale, not a reason against merging a single language for now, but I would prefer to keep not adding further help languages until a user submits a PR for them.
