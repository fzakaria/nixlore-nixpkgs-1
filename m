From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: add arch64-linux support
Date: Thu, 17 Jul 2025 16:56:10 +0000
Message-ID: <422060.r3030321140@nixpkgs.nixlore.dev>
In-Reply-To: <422060@nixpkgs.nixlore.dev>
References: <422060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422060#pullrequestreview-3030321140
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure that this works for auto-updates, taking care of all hashes. We often have a problem of broken auto-updates that only update the x86_64-linux hash.

Either describe how you tested and confirmed it already or add a (hopefully simple) update script that handles it.
