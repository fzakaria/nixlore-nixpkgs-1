From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: electron_32 -> electron
Date: Mon, 10 Mar 2025 19:44:18 +0000
Message-ID: <388734.c2711650945@nixpkgs.nixlore.dev>
In-Reply-To: <388734@nixpkgs.nixlore.dev>
References: <388734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388734#issuecomment-2711650945
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading Electron to a newer major version is known not to work in general: https://github.com/NixOS/nixpkgs/pull/279545#discussion_r1445127278

So even if we carefully test a specific upgrade and it happens to work, we need to pin to a known-working version of `electron_NN` rather than `electron`.
