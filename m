From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: clusterio
Date: Wed, 01 Jan 2025 17:05:44 +0000
Message-ID: <369614.c2567080504@nixpkgs.nixlore.dev>
In-Reply-To: <369614@nixpkgs.nixlore.dev>
References: <369614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369614#issuecomment-2567080504
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misunderstood how plugins are handled in this project. Because of this it's currently not possible to introduce a lockfile upstream. Perhaps we should package it with a local (nixpkgs) lockfile?
