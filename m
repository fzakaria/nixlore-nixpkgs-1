From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.7.2 -> 1.8.0
Date: Thu, 07 Dec 2023 00:59:29 +0000
Message-ID: <272581.c1843961479@nixpkgs.nixlore.dev>
In-Reply-To: <272581@nixpkgs.nixlore.dev>
References: <272581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272581#issuecomment-1843961479
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## TODO

The NixOS VM test currently fails for me, but does so equally before this commit, on `nixos-unstable`:

```
allowFromLighthouse: must succeed: ping -c5 10.0.100.3
allowFromLighthouse # ping: connect: Network is unreachable
allowFromLighthouse: output: 
cleanup
kill machine (pid 60)
```


Maybe there is a race?

it worked on ofborg in https://github.com/NixOS/nixpkgs/pull/236006/checks?check_run_id=13997210471
