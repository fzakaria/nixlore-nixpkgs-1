From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File collision: $out/LICENSE.txt of graalvm-ce and visualvm
Date: Thu, 03 Oct 2024 17:22:41 +0000
Message-ID: <345907.c2391939883@nixpkgs.nixlore.dev>
In-Reply-To: <345907@nixpkgs.nixlore.dev>
References: <345907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345907#issuecomment-2391939883
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might wanna reopen because visualvm still has files in §out

```
nixpkgs on  master
❯ nix build .#visualvm
nixpkgs on  master took 27s
❯ ls result/
╭───┬──────────────────────────┬──────┬──────────┬──────────────╮
│ # │           name           │ type │   size   │   modified   │
├───┼──────────────────────────┼──────┼──────────┼──────────────┤
│ 0 │ result/THIRDPARTYLICENSE │ file │ 13.8 KiB │ 54 years ago │
│ 1 │ result/bin               │ dir  │     16 B │ 54 years ago │
│ 2 │ result/etc               │ dir  │    116 B │ 54 years ago │
│ 3 │ result/platform          │ dir  │     96 B │ 54 years ago │
│ 4 │ result/visualvm          │ dir  │     96 B │ 54 years ago │
│ 5 │ result/LICENSE.txt       │ file │ 18.8 KiB │ 54 years ago │
╰───┴──────────────────────────┴──────┴──────────┴──────────────╯
```
