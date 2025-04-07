From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sou: init at 0.2.0
Date: Mon, 07 Apr 2025 19:09:20 +0000
Message-ID: <395190.c2784302154@nixpkgs.nixlore.dev>
In-Reply-To: <395190@nixpkgs.nixlore.dev>
References: <395190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395190#issuecomment-2784302154
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a [barely documented flag](https://github.com/NixOS/nix/pull/11488) to enable this, that might fix the test.
>
> ```
> __darwinAllowLocalNetworking = true;
> ```
I pushed the addition of this flag. Let’s hope it fixes the issue ([I’m pretty confident that it will](https://github.com/NixOS/nixpkgs/pull/374824#issuecomment-2661183907)).

At the very least, it didn’t break the Linux build.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sou
