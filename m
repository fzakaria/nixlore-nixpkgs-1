From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop fails to launch
Date: Wed, 14 Feb 2024 17:50:16 +0000
Message-ID: <283144.c1944317122@nixpkgs.nixlore.dev>
In-Reply-To: <283144@nixpkgs.nixlore.dev>
References: <283144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283144#issuecomment-1944317122
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now running into this as well. It's very very strange. Applying the patch mentioned by @ejpcmac allowed me to run `element-desktop` from `dmenu` and the window actually renders.

Element definitely requires Electron 28 now: https://github.com/element-hq/element-desktop/blob/develop/package.json#L98, so I'm not sure why our upgrade is making it fail.
