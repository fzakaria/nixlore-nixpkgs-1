From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Mon, 19 May 2025 20:25:04 +0000
Message-ID: <408460.c2892181304@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2892181304
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know about those Darwin packages.

I assume you don’t have a Apple device lying around to test? Can we just slap `broken` on the `meta` attribute for Darwin for this version? I would hate to see a lower-priority, minority platform be a blocker.
