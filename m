From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sun, 06 Jul 2025 08:46:44 +0000
Message-ID: <369997.c3041213767@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-3041213767
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but we already have that.:
```
in bash
~ ❯ which python3.13
/run/current-system/sw/bin/python3.13

in bash
~ ❯ realwhich python3.13
/nix/store/41dlqw1yllcj3dv0nlqsdw23gcy6b372-python3-3.13.4-env/bin/python3.13

in bash
~ ❯
```

I don't see the issue?
