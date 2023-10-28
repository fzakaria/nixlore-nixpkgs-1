From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluedevil-wizard coredumps when trying to connect to airpods
Date: Sat, 28 Oct 2023 10:14:38 +0000
Message-ID: <263935.c1783769194@nixpkgs.nixlore.dev>
In-Reply-To: <263935@nixpkgs.nixlore.dev>
References: <263935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263935#issuecomment-1783769194
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One is your earphones not pairing, and you need to look at BlueZ for that

My earphones are now paired, connected and playing music. So BlueZ works as expected ig

> The other one is bluedevil-wizard crashing on a normal exit (and yes, that was very likely a normal exit), which is resolved in the latest Qt 5 patchsets in unstable.

Closing then, as this issue was targeted towards the `bluedevil-wizard` crash
