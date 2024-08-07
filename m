From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqruff: init at 0.11.0
Date: Wed, 07 Aug 2024 18:32:37 +0000
Message-ID: <332976.c2274087072@nixpkgs.nixlore.dev>
In-Reply-To: <332976@nixpkgs.nixlore.dev>
References: <332976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332976#issuecomment-2274087072
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 332976` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sqruff

Build failed due to `cannot download sqruff-linux-x86_64-musl.tar.gz from any mirror` as `src.url` isn't interpolating `finalAttrs.version` correctly:
`https://github.com/quarylabs/sqruff/releases/download/v{finalAttrs.versio…`
