From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: remove cuda support
Date: Fri, 21 Feb 2025 22:02:30 +0000
Message-ID: <382891.c2675636560@nixpkgs.nixlore.dev>
In-Reply-To: <382891@nixpkgs.nixlore.dev>
References: <382891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382891#issuecomment-2675636560
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it still make sense to keep mxnet in nixpkgs? maybe we should just drop it altogether?

Immich still relies on it, which is how I ran into this. For that alone I think we should keep it. Maybe we should mark deprecated, but certainly a few still-maintained projects have not had time yet to move away.
