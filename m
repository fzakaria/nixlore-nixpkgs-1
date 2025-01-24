From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Fri, 24 Jan 2025 16:41:40 +0000
Message-ID: <376427.c2612954198@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2612954198
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zig 0.11 still fails to build in the sandbox, looking into it

Edit: this was fixed by https://github.com/NixOS/nixpkgs/pull/320374 but the PR only addresses 0.12 and 0.13, so I'm adding this change to 0.11 as well
