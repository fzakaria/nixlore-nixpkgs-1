From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh: system fails to boot if `flake` is not set/set to a wrong value
Date: Sun, 28 Jul 2024 04:28:32 +0000
Message-ID: <330571.c2254339267@nixpkgs.nixlore.dev>
In-Reply-To: <330571@nixpkgs.nixlore.dev>
References: <330571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330571#issuecomment-2254339267
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the point is, something as minor as setting the `FLAKE` envvar incorrectly shouldn't break boot.

But I'd want to see the logs for that or at least a minimal vm config to reproduce.
