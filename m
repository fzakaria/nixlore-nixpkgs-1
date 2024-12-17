From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hieroglyphic: 1.1.0 -> 2.0.0
Date: Tue, 17 Dec 2024 00:17:19 +0000
Message-ID: <365554.c2547214861@nixpkgs.nixlore.dev>
In-Reply-To: <365554@nixpkgs.nixlore.dev>
References: <365554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365554#issuecomment-2547214861
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you seen the previous PR that tried to update to 2.0.0?

Ah no, I had missed that

> There was an issue with the source hashes on darwin.

I'm assuming that's from a `fetchCargoVendor` bug? Would it be better to fallback onto `importCargoLock` here?
