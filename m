From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 18:29:08 +0000
Message-ID: <308097.c2366906099@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366906099
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’ll run an update to see if I get that CUDA 12.6 (and the newest kernel) and see if it continues working or if it gets the same problems as you’re having.

If it helps any, I'm using the xamond version of the kernel too. Also a thing I recommend is downloading the flake and using `nix-inspect` to inspect the flake's config values in more detail. Maybe there's some value I missed in my configuration somehow.
