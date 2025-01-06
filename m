From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Mon, 06 Jan 2025 15:27:47 +0000
Message-ID: <371458.c2573345286@nixpkgs.nixlore.dev>
In-Reply-To: <371458@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#issuecomment-2573345286
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: Only changed the maintainer because I wasn't sure you were still up for it.

Unfortunately I pulled at a thread and discovered that this module is not working correctly. Configuration changes get lost when the service is restarted - it's loading `userConfig` from the ContentRoot in the /nix/store, not from `/var/lib/lubelogger`. 

I've put up a PR for this issue here: https://github.com/hargata/lubelog/pull/781
