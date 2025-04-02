From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: python specify dependencies package as arguments
Date: Wed, 02 Apr 2025 06:04:07 +0000
Message-ID: <395366.c2771422065@nixpkgs.nixlore.dev>
In-Reply-To: <395366@nixpkgs.nixlore.dev>
References: <395366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395366#issuecomment-2771422065
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the more conventional fix would be to change the line in all-packages.nix to read:

```
cloud-init = callPackage ../tools/virtualization/cloud-init { };
```
Which should immediately fix the error.
