From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scid: 5.0.2 -> 5.1.202601
Date: Sun, 22 Dec 2024 10:38:21 +0000
Message-ID: <367137.r2519596889@nixpkgs.nixlore.dev>
In-Reply-To: <367137@nixpkgs.nixlore.dev>
References: <367137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367137#pullrequestreview-2519596889
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
➜  ~ /nix/store/2b33vikmwqa8bpmvjpcbpb5cz6l8kn39-scid-5.1.0/bin/scid
can't find package Tk 8.6
    while executing
"package require Tk  8.6"
    (file "/nix/store/2b33vikmwqa8bpmvjpcbpb5cz6l8kn39-scid-5.1.0/share/tcl/start.tcl" line 36)
```

maybe missing a dependency? Or am I running it wrong?
