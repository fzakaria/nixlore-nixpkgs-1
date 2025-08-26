From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Tue, 26 Aug 2025 06:15:41 +0000
Message-ID: <411517.c3222768624@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#issuecomment-3222768624
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this a bit closer (just building random packages that depends on cohttp) it seems like this breaks a couple of more packages. `ocsigen_server`, `cohttp-lwt-jsoo` (just to try a random cohttp package) and the `resto` packages.

The resto packages could be dropped, they seem to be unmaintained upstream and I added them to allow packaging Tezos. But ocsigen_server and the other cohttp packages needs to work.
