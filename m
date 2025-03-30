From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.16.1 -> 0.17.0
Date: Sun, 30 Mar 2025 20:57:04 +0000
Message-ID: <394713.c2764742367@nixpkgs.nixlore.dev>
In-Reply-To: <394713@nixpkgs.nixlore.dev>
References: <394713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394713#issuecomment-2764742367
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it builds but I saw some test failure I guess ?
```
termscp> Executing versionCheckPhase
termscp> Did not find version 0.17.0 in the output of the command /nix/store/qcc9b7rz0lsvljnv3qzlp37qkbxcwa5x-termscp-0.17.0/bin/termscp --help
termscp> Usage: termscp [<positional...>] [-b <bookmark...>] [-D] [-P <password...>] [-q] [-T <ticks>] [-v] [--wno-keyring] [<command>] [<args>]
termscp> 
termscp> where positional can be: 
termscp>         - [address_a] [address_b] [local-wrkdir]
```
