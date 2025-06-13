From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: Provide libpcap.so.0.8 symlink for compatibility with debian software
Date: Fri, 13 Jun 2025 17:18:14 +0000
Message-ID: <416225.c2971009980@nixpkgs.nixlore.dev>
In-Reply-To: <416225@nixpkgs.nixlore.dev>
References: <416225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416225#issuecomment-2971009980
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so soversions exist for a reason. I wonder if `libpcap.so.1` which we are having in nixpkgs is actually ABI-compatible to `libpcap.so.0`.
