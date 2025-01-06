From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.18.1 -> 4.20.0
Date: Mon, 06 Jan 2025 10:20:40 +0000
Message-ID: <354695.c2572804772@nixpkgs.nixlore.dev>
In-Reply-To: <354695@nixpkgs.nixlore.dev>
References: <354695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354695#issuecomment-2572804772
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [these commits](https://github.com/rpm-software-management/rpm/commits/4d621e48e07ccf7aac68b4ceabf14b2fd827b2a4/plugins/unshare.c) break execution of `rpm` within the Nix sandbox. Did you run into the same thing by any chance @baloo?

EDIT: A `-DHAVE_UNSHARE=OFF` or `-DENABLE_PLUGINS=OFF` does the job for this.
