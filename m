From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: replace amazonImage with amazonConfig
Date: Tue, 29 Apr 2025 12:09:37 +0000
Message-ID: <402794.r2803174882@nixpkgs.nixlore.dev>
In-Reply-To: <402794@nixpkgs.nixlore.dev>
References: <402794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402794#pullrequestreview-2803174882
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nixos/release-combined.nix` needs to do something about this line
```nix
        (onSystems [ "x86_64-linux" "aarch64-linux" ] "nixos.amazonImage")
```
(drop or rename; this is the channel-blocking set of builds)
