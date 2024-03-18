From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Mon, 18 Mar 2024 15:47:17 +0000
Message-ID: <296679.c2004280553@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2004280553
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question, since this is using the binary, and that appears to be under [EULA](https://github.com/owncloud/ocis/releases/download/v5.0.0/End-User-License-Agreement-for-ownCloud-Infinite-Scale.pdf), should the license be `agpl3Only` or should it be marked unfree?

Edit: Yea, I dunno, but this part from the EULA makes me really want to mark this unfree:

```
(a) Commercial Use
You must not install and use ownCloud Infinite Scale for Commercial Use.
```

Edit 2: Done.
