From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Wed, 17 Jul 2024 19:19:14 +0000
Message-ID: <327978.c2234065997@nixpkgs.nixlore.dev>
In-Reply-To: <327978@nixpkgs.nixlore.dev>
References: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978#issuecomment-2234065997
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should definitely be improved. I think to be honest, meilisearch is creating problems in the first place by making all minor versions not compatible with each other. However we could improve upon that, no one had the time to do that yet.
If you had time to make that improvement , merging should come relatively fast.
