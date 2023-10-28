From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluedevil-wizard coredumps when trying to connect to airpods
Date: Sat, 28 Oct 2023 10:11:45 +0000
Message-ID: <263935.c1783768581@nixpkgs.nixlore.dev>
In-Reply-To: <263935@nixpkgs.nixlore.dev>
References: <263935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263935#issuecomment-1783768581
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two different issues here. One is your earphones not pairing, and you need to look at BlueZ for that. The other one is bluedevil-wizard crashing on a normal exit (and yes, that was very likely a normal exit), which is resolved in the latest Qt 5 patchsets in unstable.
