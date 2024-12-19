From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-gapps-hook: fix unbound variable error with `set -u`
Date: Thu, 19 Dec 2024 12:41:14 +0000
Message-ID: <366514.c2553741038@nixpkgs.nixlore.dev>
In-Reply-To: <366514@nixpkgs.nixlore.dev>
References: <366514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366514#issuecomment-2553741038
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to staging-next for less rebuilds while testing.

The only test I did is running `$(nix-build -A opentabletdriver.fetch-deps)` which no longer crashes.
