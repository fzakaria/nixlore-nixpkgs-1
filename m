From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zizmor: remove unneeded `openssl` from the `buildInputs`
Date: Tue, 07 Jan 2025 23:07:36 +0000
Message-ID: <371946.r2535542440@nixpkgs.nixlore.dev>
In-Reply-To: <371946@nixpkgs.nixlore.dev>
References: <371946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371946#pullrequestreview-2535542440
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I was just testing this in https://github.com/Erethon/nixpkgs/commit/c8c0c9252e6df67c8e2f83565b2d30d24fc14aa3 (together with a version bump). Tested on NixOS and can confirm with ldd that openssl isn't linked anymore.

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
