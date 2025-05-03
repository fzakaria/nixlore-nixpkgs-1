From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Sat, 03 May 2025 19:59:23 +0000
Message-ID: <369216.c2848783917@nixpkgs.nixlore.dev>
In-Reply-To: <369216@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#issuecomment-2848783917
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, it looks like my review never showed up

My comment was

I think we can default to /var/lib/meilisearch and skip the null checks everywhere.
The readwrite directive will essentially not have effect and same for the tmp rules.

Sorry for the delay in this

Appart from that and the merge conflict, this looks good.
