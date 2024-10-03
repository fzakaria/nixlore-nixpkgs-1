From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pebble: 2.4.0 -> 2.6.0
Date: Thu, 03 Oct 2024 13:32:30 +0000
Message-ID: <331721.c2391433828@nixpkgs.nixlore.dev>
In-Reply-To: <331721@nixpkgs.nixlore.dev>
References: <331721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331721#issuecomment-2391433828
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man can you take a look at the failure for x86_64-linux? I'm sure it's a flake that'd probably not appear the next time we trigger it, but it might make sense to harden against this too.
