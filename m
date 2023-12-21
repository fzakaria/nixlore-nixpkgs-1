From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: Fix adding stream_compression tool
Date: Thu, 21 Dec 2023 15:56:30 +0000
Message-ID: <275847.r1793249384@nixpkgs.nixlore.dev>
In-Reply-To: <275847@nixpkgs.nixlore.dev>
References: <275847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275847#pullrequestreview-1793249384
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If I understand correctly your fix, it is the case that extraPackages is not completely subsumed by settings.stream_compress. Then please reword the deprecation warning to explain the action to take, and/or write release notes that explain how to modify configurations.
