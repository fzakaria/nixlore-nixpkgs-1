From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-{meta,signal,whatsapp}: build with goolm
Date: Thu, 29 Aug 2024 23:51:04 +0000
Message-ID: <337571.c2319481725@nixpkgs.nixlore.dev>
In-Reply-To: <337571@nixpkgs.nixlore.dev>
References: <337571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337571#issuecomment-2319481725
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We marked it as experimental as of https://github.com/mautrix/go/releases/tag/v0.17.0, so maybe:

> This option enables the use of an experimental pure-Go implementation of the Olm protocol instead of libolm for end-to-end encryption. Using goolm is not recommended by the mautrix developers, but they are interested in people trying it out in non-production-critical environments and reporting any issues they run into.

Given the issues that people have already mentioned, I think we should warn people about using this in production-critical environments.
