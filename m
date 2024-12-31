From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Tue, 31 Dec 2024 14:31:26 +0000
Message-ID: <369216.c2566497451@nixpkgs.nixlore.dev>
In-Reply-To: <369216@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#issuecomment-2566497451
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could have statedirectory be an mkif with the condition that datadir = /var/lib/meilisearch for example

Statedirectory handle the creation of a directory with special permissions , thats it as far as i know. But yes, better to keep it.
