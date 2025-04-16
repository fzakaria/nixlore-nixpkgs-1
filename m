From: "ilyist" <ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlight: 1.3.9 -> 1.3.14; moonlight: improved stuff and fixed updating
Date: Wed, 16 Apr 2025 10:34:05 +0000
Message-ID: <389945.c2809159570@nixpkgs.nixlore.dev>
In-Reply-To: <389945@nixpkgs.nixlore.dev>
References: <389945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389945#issuecomment-2809159570
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating moonlight to 1.3.14, but got this error below. It should be offline because the sandboxed nix build normally doesn't have internet access nor could I find a solution to this problem.
```
Configuring pnpm store
 ERROR  GET https://registry.npmjs.org/pnpm: request to https://registry.npmjs.org/pnpm failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org
For help, run: pnpm help config
```
[logs.txt](https://github.com/user-attachments/files/19775571/logs.txt)
