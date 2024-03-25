From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 0.20.1-unstable-2024-02-18 -> 0.20.1-unstable-2024-03-08
Date: Mon, 25 Mar 2024 14:45:27 +0000
Message-ID: <296371.c2018170552@nixpkgs.nixlore.dev>
In-Reply-To: <296371@nixpkgs.nixlore.dev>
References: <296371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296371#issuecomment-2018170552
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unrelated to the changes in this commit, but the auto-update script looks like it is failing.
https://r.ryantm.com/log/invidious/2024-03-15.log
```console
o auto update branch exists
Successfully finished processing
cachix "/nix/store/217j2bf0fjal95p8mfglwkyr22f5f6dq-invidious-0.20.1-unstable-2024-03-08"
Received ExitFailure 1 when running
Raw command: /nix/store/fmx804pc0bs1966xq5bb67kark2mww9r-git-2.43.2/bin/git commit -am "invidious: 0.20.1-unstable-2024-02-18 -> 0.20.1-unstable-2024-03-08"
Standard output:

On branch auto-update/invidious
nothing to commit, working tree clean
```
