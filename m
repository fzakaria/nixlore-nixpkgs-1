From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/netbird: robustness improvements
Date: Thu, 26 Jun 2025 10:43:39 +0000
Message-ID: <420183.c3008037857@nixpkgs.nixlore.dev>
In-Reply-To: <420183@nixpkgs.nixlore.dev>
References: <420183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420183#issuecomment-3008037857
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just `netbird` implies you're working on a package, but here you edit a module and a test. Use `nixos/netbird` and `tests/netbird` where applicable
