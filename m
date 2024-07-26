From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkrunfw: 4.0.0-unstable-2024-06-10 -> 4.2.0, libkrun: 1.9.3 -> 1.9.4
Date: Fri, 26 Jul 2024 02:40:38 +0000
Message-ID: <330054.c2251857366@nixpkgs.nixlore.dev>
In-Reply-To: <330054@nixpkgs.nixlore.dev>
References: <330054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330054#issuecomment-2251857366
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested krunvm but couldn't get krun to work:
```
Error: Failed to set up user, bailing out

Caused by:
    0: Failed to read directory `/dev/dri`
    1: No such file or directory (os error 2)
```
cc @RossComputerGuy
