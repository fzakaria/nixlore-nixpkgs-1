From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: dedupe identically nativeMessageHosts packages
Date: Fri, 18 Oct 2024 01:25:45 +0000
Message-ID: <335253.r2376718550@nixpkgs.nixlore.dev>
In-Reply-To: <335253@nixpkgs.nixlore.dev>
References: <335253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335253#pullrequestreview-2376718550
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably makes more sense to `lib.unique` on the whole thing, no? This doesn't cover the case when the same host is added multiple ways.
