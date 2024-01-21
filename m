From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 21 Jan 2024 20:47:22 +0000
Message-ID: <281819.c1902759068@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1902759068
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out how to fix it. I rebased the commit to release-23.11 on my fork and then that automatically re-did the CI. Looks like all tests are passing now.
