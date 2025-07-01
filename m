From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 13:01:36 +0000
Message-ID: <419604.c3023927574@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3023927574
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the biggest problem currently is node modules, right?
It seems to build natively in the 4 arch's, don't know if sandbox is only used for cross-tests or if it's used elsewhere.

If not used elsewhere, I think this can be merged as-is right now

later could be adapted to buildBunModule
also see https://github.com/NixOS/nixpkgs/pull/414837
