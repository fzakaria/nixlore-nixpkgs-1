From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Sun, 25 Aug 2024 01:29:42 +0000
Message-ID: <334243.c2308610833@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2308610833
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode that's a pretty smart move actually
It needs to be modified to the output that `sw_vers` uses as it internally parsed if I'm not mistaken

Example:
```
ProductName: macOS
ProductVersion: 14.5
BuildVersion: 23F79
```
I think we can just override the product version if that's the case.
I don't remember the build version to be used in any kind of way but I need to double check also the format
