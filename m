From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] electron{,-bin}: add passthru.dist attribute and use treewide
Date: Wed, 03 Jul 2024 17:34:14 +0000
Message-ID: <313442.c2206872161@nixpkgs.nixlore.dev>
In-Reply-To: <313442@nixpkgs.nixlore.dev>
References: <313442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313442#issuecomment-2206872161
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels reasonable to me.

The main issue is that if we want to support Darwin, the directory used must be writable... In the case of `bruno` the original script didn't care about building on Darwin, that's why it just used electron.dist directly.
