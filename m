From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaraco-abode: 5.1.0 -> 5.1.1
Date: Sun, 31 Mar 2024 04:51:05 +0000
Message-ID: <298519.r1970097565@nixpkgs.nixlore.dev>
In-Reply-To: <298519@nixpkgs.nixlore.dev>
References: <298519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298519#pullrequestreview-1970097565
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `substituteInPlace` in `postPatch` is no longer needed.
