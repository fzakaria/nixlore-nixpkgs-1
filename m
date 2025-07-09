From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 2.2.8 -> 3.0.1
Date: Wed, 09 Jul 2025 06:54:56 +0000
Message-ID: <422276.c3051398630@nixpkgs.nixlore.dev>
In-Reply-To: <422276@nixpkgs.nixlore.dev>
References: <422276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422276#issuecomment-3051398630
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new git dependency to `https://github.com/ramya-rao-a/css-parser` renamed to `@emmetio/css-parser` seems a bit weird :thinking:. I get the concept of finished code and all, but why would you introduce a new dependency to some git repo last updated 8 years ago?

I'll check if we can fix this upstream rather than doing workarounds here.
