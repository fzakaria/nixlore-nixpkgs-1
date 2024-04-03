From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: fix for pyparsing 3.1.2
Date: Wed, 03 Apr 2024 08:48:12 +0000
Message-ID: <300887.c2033945876@nixpkgs.nixlore.dev>
In-Reply-To: <300887@nixpkgs.nixlore.dev>
References: <300887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300887#issuecomment-2033945876
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Nixpkgs manual (first link) actually says we should only activate `qtwayland` on Linux-based systems...

Definitely, but it's OK for this package, where `meta.platforms` is set to `lib.platforms.linux`.
