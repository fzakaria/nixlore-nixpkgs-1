From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: micro-headless (or similar)
Date: Mon, 02 Sep 2024 17:24:54 +0000
Message-ID: <338934.c2325128391@nixpkgs.nixlore.dev>
In-Reply-To: <338934@nixpkgs.nixlore.dev>
References: <338934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338934#issuecomment-2325128391
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have no explicit policy prohibiting green aliases. I will create something about this.

On the other hand I do not see why creating a dedicated NixOS module for it - at least not now. You can merely throw it at environment.systemPackages and the effect will be the same.
