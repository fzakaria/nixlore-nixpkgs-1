From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ntpd-rs: Handle configuring NTP pools
Date: Thu, 08 May 2025 15:48:39 +0000
Message-ID: <403903.r2825607838@nixpkgs.nixlore.dev>
In-Reply-To: <403903@nixpkgs.nixlore.dev>
References: <403903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403903#pullrequestreview-2825607838
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While I don't think matching for `pool` in the server hostname is a particularly good criteria to determine if the hostname is in fact a pool, the change in behaviour of setting pool vs. server in case only a single IP is returned per host shouldn't be significant.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
