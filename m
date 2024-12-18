From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: skip scrub if one is in progress
Date: Wed, 18 Dec 2024 15:45:20 +0000
Message-ID: <362131.c2551659971@nixpkgs.nixlore.dev>
In-Reply-To: <362131@nixpkgs.nixlore.dev>
References: <362131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362131#issuecomment-2551659971
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's actually a better approach. I started a scrub and attempting to start a scrub while one is in progress, I get the following error message:

```
cannot scrub $ZPOOL: currently scrubbing; use 'zpool scrub -s' to cancel scrub
```

I'll push another commit soon-ish.
