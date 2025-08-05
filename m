From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ply: 2.1.1+ -> 2.4.0
Date: Tue, 05 Aug 2025 09:48:14 +0000
Message-ID: <404981.c3154404177@nixpkgs.nixlore.dev>
In-Reply-To: <404981@nixpkgs.nixlore.dev>
References: <404981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404981#issuecomment-3154404177
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*ping* are there any concerns with the PR? I have not tested `ply` against the 5.4 or older kernels. It builds (as evidenced by the `nixpkgs-review`), but will probably fail at runtime. The minimum supported kernel version is 5.5 since the 2.3.0 release (according to the Changelog).

https://github.com/wkz/ply/blob/master/CHANGELOG.md
