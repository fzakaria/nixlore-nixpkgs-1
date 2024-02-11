From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cantools: 39.4.4 -> 39.4.5
Date: Sun, 11 Feb 2024 00:27:59 +0000
Message-ID: <287883.r1874283637@nixpkgs.nixlore.dev>
In-Reply-To: <287883@nixpkgs.nixlore.dev>
References: <287883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287883#pullrequestreview-1874283637
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`postPatch` no longer needed
`matplotlib` should be moved to `passthru.optional-dependencies.plot`
