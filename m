From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Tue, 24 Dec 2024 23:03:01 +0000
Message-ID: <344875.c2561482985@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2561482985
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There might similarly be another cause at play, but the "file not found" symptom looks similar to one I saw on Arch when `/etc/lsb-release` did not exist. I didn't see a way to point this at another location. I suspect that if it it could be pointed at a file saying the OS is Ubuntu 20.04, it might allow PCOIP connectivity to function.

I just checked and that file exists on my machine... 

```
❯ cat /etc/lsb-release 
───────┬─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: /etc/lsb-release
───────┼─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ DISTRIB_CODENAME=warbler
   2   │ DISTRIB_DESCRIPTION="NixOS 25.05 (Warbler)"
   3   │ DISTRIB_ID=nixos
   4   │ DISTRIB_RELEASE="25.05"
   5   │ LSB_VERSION="25.05 (Warbler)"
```
