From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2024.1.0 -> 2024.2.0
Date: Thu, 08 Feb 2024 01:00:12 +0000
Message-ID: <287091.r1869096451@nixpkgs.nixlore.dev>
In-Reply-To: <287091@nixpkgs.nixlore.dev>
References: <287091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287091#pullrequestreview-1869096451
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested build on x86_64-linux, tested basic func, copying to clipboard. Notably, seems they changed something with the state, got logged-out and then when running the old version it says `logged in as … on __$2__` on the unlock screen. So probably downgrading would be non-trivial.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
