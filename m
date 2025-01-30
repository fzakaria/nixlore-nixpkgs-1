From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkvm: init at 1.2.1
Date: Thu, 30 Jan 2025 22:53:58 +0000
Message-ID: <378103.c2625782331@nixpkgs.nixlore.dev>
In-Reply-To: <378103@nixpkgs.nixlore.dev>
References: <378103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378103#issuecomment-2625782331
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At `snarkvm` they have an update subcommand :
```bash
snarkvm update --help
Update SnarkVM to the latest version

Usage: snarkvm update [OPTIONS]

Options:
  -l, --list   Lists all available versions of Aleo
  -q, --quiet  Suppress outputs to terminal
  -h, --help   Print help
  ```
  This I assume should not be used when running on nix, how should I handle it?
