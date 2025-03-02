From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: Regression for syscall filters
Date: Sun, 02 Mar 2025 19:27:53 +0000
Message-ID: <385603.c2692869871@nixpkgs.nixlore.dev>
In-Reply-To: <385603@nixpkgs.nixlore.dev>
References: <385603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385603#issuecomment-2692869871
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked like a charm!
added:
```nix
services.postgresql.systemCallFilter = {
  "~@resources".enable = false;
};
```
