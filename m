From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniupnpc: 2.2.7 -> 2.2.8 , support static build
Date: Wed, 10 Jul 2024 09:04:03 +0000
Message-ID: <325273.c2219958540@nixpkgs.nixlore.dev>
In-Reply-To: <325273@nixpkgs.nixlore.dev>
References: <325273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325273#issuecomment-2219958540
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be interested in triaging and patching stuff here, including sending stuff upstream. Going by https://github.com/transmission/transmission/pull/6907/files#diff-5631965d253feb0720bcea80f285ac7e3fb20818fe46fc846706b3dba8e9b32c, it’s just a matter of adding `NULL, 0` to the argument list. A shame that upstream doesn’t seem to priority API stability even for a trivial case like this, though.
