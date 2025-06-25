From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/systems: move kernel configuration out of the platform structure
Date: Wed, 25 Jun 2025 20:36:01 +0000
Message-ID: <419895.c3006072013@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895#issuecomment-3006072013
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force‐pushed to fix some bugs, hopefully.

Since ARMv5 is in such a not‐great state it may not be the worst idea to skip introducing `lib.systems.examples.armv5tel-multiplatform` entirely and just drop it from the cross release set. The platform would still be as usable as it is now by specifying a configuration string explicitly. Open to feedback on this.

> I prolly lack the required expertise for answering this, and the hardware for testing it (I have a BE-only machine, we currently only have a config for building LE).

Fair enough! We do only assume PowerNV for little‐endian POWER, so this should hopefully not make anything worse in that regard.
