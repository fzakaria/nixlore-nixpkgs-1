From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: fix failing build
Date: Thu, 11 Jul 2024 08:49:43 +0000
Message-ID: <326166.c2222378331@nixpkgs.nixlore.dev>
In-Reply-To: <326166@nixpkgs.nixlore.dev>
References: <326166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326166#issuecomment-2222378331
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This happened after a staging hit nixos-unstable recently, it broke many packages like this.

Do you know why the unstable documentation still says the flag is disabled by default? My guess is that either no one updated it, or the commit hasn't reached `nixpkgs-unstable` which it's based on (I don't know if it actually is).
