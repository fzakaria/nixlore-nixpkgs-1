From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrypted: init at 0.139.0
Date: Mon, 12 May 2025 14:54:49 +0000
Message-ID: <404971.c2872902548@nixpkgs.nixlore.dev>
In-Reply-To: <404971@nixpkgs.nixlore.dev>
References: <404971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404971#issuecomment-2872902548
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is that, when scrypted eventually updates its version of `portable-python` beyond my pinned `0.1.131`, the version actually gets downgraded by this snippet. I think that since I need to patch the dependencies anyways in order to get a working package, it's fine to include it for now, but in theory it's just extra unneeded technical debt.
