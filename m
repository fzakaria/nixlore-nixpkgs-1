From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 22.1std.2.922 -> 23.1std.0.991
Date: Thu, 11 Jan 2024 07:34:56 +0000
Message-ID: <280121.r1814861417@nixpkgs.nixlore.dev>
In-Reply-To: <280121@nixpkgs.nixlore.dev>
References: <280121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280121#pullrequestreview-1814861417
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests done:
* `quartus` opens fine.
* `vlog` and `vcom` help text works.
* `quartus-prime-lite.tests` pass (incl. https://github.com/NixOS/nixpkgs/pull/277774)

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
