From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: remove warning about mdadm
Date: Sun, 10 Dec 2023 10:05:19 +0000
Message-ID: <273308.r1774003406@nixpkgs.nixlore.dev>
In-Reply-To: <273308@nixpkgs.nixlore.dev>
References: <273308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273308#pullrequestreview-1774003406
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jeesh, I hate mdadm.conf format.

Double checking the man page it shows the syntax without `=`:

```
 PROGRAM /usr/sbin/handle-mdadm-events
```

Did you test your change? I can imagine mdadm being lax about the syntax, but still ... 
Is there an existing test you could augment?
