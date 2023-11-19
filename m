From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: 3.3.4 -> 3.4.0
Date: Sun, 19 Nov 2023 20:56:11 +0000
Message-ID: <267721.r1738723083@nixpkgs.nixlore.dev>
In-Reply-To: <267721@nixpkgs.nixlore.dev>
References: <267721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267721#pullrequestreview-1738723083
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64 NixOS using:

```
NIXPKGS_ALLOW_UNFREE=1 nix run .#ngrok --impure
```

Basic functionality seems to be working :+1:

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
