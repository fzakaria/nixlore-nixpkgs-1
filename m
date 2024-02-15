From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage: fetchAttrs: ${name}-deps.tar.gz is platform-dependent
Date: Thu, 15 Feb 2024 14:41:48 +0000
Message-ID: <289016.c1946234433@nixpkgs.nixlore.dev>
In-Reply-To: <289016@nixpkgs.nixlore.dev>
References: <289016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289016#issuecomment-1946234433
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We attempted to improve this situation in jaxlib at one point by just trying to fetch everything all the time, but IIRC there was some conflict that prevented us from reducing things down to a single hash. I suspect this was due to some (mis)configuration upstream.
