From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 11.1.0 -> 11.1.1
Date: Mon, 02 Jun 2025 12:49:22 +0000
Message-ID: <411344.c2930542499@nixpkgs.nixlore.dev>
In-Reply-To: <411344@nixpkgs.nixlore.dev>
References: <411344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411344#issuecomment-2930542499
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Malix-Labs I just tried in a VM of NixOS 25.05 and it works fine.

The issue here (I’m assuming) seems to be your internet connection. The archive is 222MB for linux x86_64 and around the same size for other architectures. It can be quite long to download depending on your connection speed.

Sadly, [the output doesn’t show the download progress](https://github.com/NixOS/nixpkgs/issues/156930), but I’m pretty sure if you wait long enough it will work. You can always use a system monitoring tool to see if there is indeed some network activity.
