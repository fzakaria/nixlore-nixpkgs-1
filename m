From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: 3.15.0 -> 3.19.2
Date: Mon, 15 Apr 2024 06:22:35 +0000
Message-ID: <302629.c2055545456@nixpkgs.nixlore.dev>
In-Reply-To: <302629@nixpkgs.nixlore.dev>
References: <302629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302629#issuecomment-2055545456
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Linux hq 6.1.72 #1-NixOS SMP PREEMPT_DYNAMIC Wed Jan 10 16:10:37 UTC 2024 x86_64 GNU/Linux
OS: NixOS 23.11.2936.428544ae95ee (Tapir) x86_64
```

> Maybe we should disable the tests or patch out the ones that require docker, I'll take a look

Yes, think we don't [need to run the tests](https://groups.google.com/g/nix-devel/c/AVc5f5tbIMU) when all we want to do is to build the package and run it on our systems
