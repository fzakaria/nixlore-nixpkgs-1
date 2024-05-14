From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: always set --print-errorlogs
Date: Tue, 14 May 2024 12:50:06 +0000
Message-ID: <311644.c2110148568@nixpkgs.nixlore.dev>
In-Reply-To: <311644@nixpkgs.nixlore.dev>
References: <311644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311644#issuecomment-2110148568
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so, because those are all installCheckPhase, which the hook doesn't cover.
