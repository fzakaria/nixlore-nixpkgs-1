From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.{fetchCargoVendor,importCargoLock}: support lockfile v4 escaping
Date: Wed, 08 Jan 2025 15:19:47 +0000
Message-ID: <371795.c2577936584@nixpkgs.nixlore.dev>
In-Reply-To: <371795@nixpkgs.nixlore.dev>
References: <371795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371795#issuecomment-2577936584
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this fix anything urgent or unbreak failing builds on `-next`? In general we don’t merge large rebuilds for things other than fixes for `staging-next` problems into the branch without coordination in the Matrix room unless it’s early enough in the cycle that it’s not throwing away any builds; see [the contributor documentation](https://github.com/NixOS/nixpkgs/blob/3b1c80939d45a98eaf88a7731ad4f6bf558b6521/CONTRIBUTING.md#staging).

(~6k rebuilds at this stage in the cycle is probably small enough that this isn’t a big problem, to be clear; I just want to check you’re aware of the general procedures here to ward off any future mass‐rebuild problems.)
