From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jax: 0.4.28 -> 0.4.30
Date: Sun, 14 Jul 2024 22:21:55 +0000
Message-ID: <326755.c2227501312@nixpkgs.nixlore.dev>
In-Reply-To: <326755@nixpkgs.nixlore.dev>
References: <326755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326755#issuecomment-2227501312
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm why is this package not being excluded? this at least the 3rd such PR, and we have `passthru.skipBulkUpdate = true;` set on the package.

see https://github.com/NixOS/nixpkgs/pull/321881 https://github.com/NixOS/nixpkgs/pull/320120 and possibly others
