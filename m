From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus: add support for software TPMs
Date: Tue, 23 Apr 2024 13:24:12 +0000
Message-ID: <306239.r2017264417@nixpkgs.nixlore.dev>
In-Reply-To: <306239@nixpkgs.nixlore.dev>
References: <306239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306239#pullrequestreview-2017264417
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Wish we could run aarch64 VM tests

Noticed this at the test cleanup, I'm not sure if it's an actual problem since the tests do succeed.

```
2024/04/23 13:24:25 socat[70] E connect(, AF=1 "/build/vm-state-machine/machine-swtpm/socket", 46): No such file or directory
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
