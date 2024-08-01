From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Thu, 01 Aug 2024 22:09:15 +0000
Message-ID: <323493.c2264097828@nixpkgs.nixlore.dev>
In-Reply-To: <323493@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#issuecomment-2264097828
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up that pnpm had a [bug](https://github.com/pnpm/pnpm/issues/6300) where attempting to install deps using `--filter` wasn't behaving as expected in certain cases.

The issue was fixed in pnpm `v9.5.0`. nixos-unstable is currently on `v9.4.0` (an update [PR](https://github.com/NixOS/nixpkgs/pull/325837) to `v9.6.0` is pending).
