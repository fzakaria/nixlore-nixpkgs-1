From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 02:26:33 +0000
Message-ID: <352502.c2448893094@nixpkgs.nixlore.dev>
In-Reply-To: <352502@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#issuecomment-2448893094
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build requires `ibtool`, which we don't have in the old SDK. Haven't checked the new one yet, but will have a look later.
