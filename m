From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermostLatest: 10.9.2 -> 10.10.1
Date: Mon, 28 Jul 2025 01:32:30 +0000
Message-ID: <422855.c3124925478@nixpkgs.nixlore.dev>
In-Reply-To: <422855@nixpkgs.nixlore.dev>
References: <422855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422855#issuecomment-3124925478
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test breakage is mostly due to timeouts, FWIW. The full ~15000+ test suite takes a long time, I always just run them locally.
