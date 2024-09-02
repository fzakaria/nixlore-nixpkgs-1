From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: disallow nullable diskSize
Date: Mon, 02 Sep 2024 11:04:41 +0000
Message-ID: <338967.c2324454579@nixpkgs.nixlore.dev>
In-Reply-To: <338967@nixpkgs.nixlore.dev>
References: <338967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338967#issuecomment-2324454579
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It had 1-10 rebuilds on Linux and 0 on darwin when i targeted staging, and now 101-500 on master. :confused: Going to try finding out why, and whether we already got this in staging or so after lunch :)
