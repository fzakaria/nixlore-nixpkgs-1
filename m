From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vprof: init at 0.38
Date: Fri, 01 Dec 2023 14:23:33 +0000
Message-ID: <271419.c1836201662@nixpkgs.nixlore.dev>
In-Reply-To: <271419@nixpkgs.nixlore.dev>
References: <271419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271419#issuecomment-1836201662
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great. But we don't prefer to commit a lock file because it would make the nixpkgs tarball too heavy.
The best way is to ask upstream to add package-lock.json, but for now it might be better to get the source from PyPI.
