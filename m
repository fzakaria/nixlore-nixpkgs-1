From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: build static wrappers on static platforms
Date: Fri, 19 Dec 2025 11:56:40 +0000
Message-ID: <320138.r3598333385@nixpkgs.nixlore.dev>
In-Reply-To: <320138@nixpkgs.nixlore.dev>
References: <320138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320138#pullrequestreview-3598333385
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My comment from https://github.com/NixOS/nixpkgs/pull/390021#discussion_r2008910494 still applies, I believe. We should not try to replicate the same as the static adapter, but just use the `NIX_CFLAGS...` variables that are already set.
