From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Fri, 12 Jul 2024 07:35:30 +0000
Message-ID: <311189.c2225001528@nixpkgs.nixlore.dev>
In-Reply-To: <311189@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#issuecomment-2225001528
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reworded the commits and applied `nixfmt-rfc-style` as appropriate.

```bash
$ nix build .#nixosTests.localsend --print-out-paths
/nix/store/m2zm8niq57wwxg2gawzhnnd3xwqka03b-vm-test-run-localsend
```
succeeds.
