From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 5.5.1 -> 5.12.2
Date: Thu, 11 Jul 2024 00:37:19 +0000
Message-ID: <320566.c2221771467@nixpkgs.nixlore.dev>
In-Reply-To: <320566@nixpkgs.nixlore.dev>
References: <320566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320566#issuecomment-2221771467
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the failure log:

```
fatal: could not read Username for 'https://github.com': No such device or address
```
Is this something to do with the configuration of the machine running nixpkgs-review?

The build worked here: https://logs.ofborg.org/?key=nixos/nixpkgs.320566&attempt_id=3e25a160-16e6-4b66-8ce6-93a0d37d7b59
