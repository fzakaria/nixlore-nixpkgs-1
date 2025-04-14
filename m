From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Mon, 14 Apr 2025 01:40:51 +0000
Message-ID: <397626.c2800271147@nixpkgs.nixlore.dev>
In-Reply-To: <397626@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#issuecomment-2800271147
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron FYI: 

https://www.openwall.com/lists/oss-security/2025/04/09/6

```
Regarding the Portable OpenSSH 10.0 release:

Due to an error in the release process, the recent Portable OpenSSH
release identifies itself as 10.0p2 rather than the intended 10.0p1.

We do not intend to make a new release to fix this mistake. This
portable OpenSSH release will henceforth be knows as 10.0p2 and no
release numbered 10.0p1 will be made.

Sorry for the confusion,
Damien Miller
```

The URL is still 10.0p1, but the package identifies itself as 10.0p2:

> OpenSSH_10.0p2, OpenSSL 3.4.1 11 Feb 2025

Any thoughts about what we should do? It doesn't seem like a blocker, but it is weird.
