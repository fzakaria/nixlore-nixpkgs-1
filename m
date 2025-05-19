From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Mon, 19 May 2025 19:33:27 +0000
Message-ID: <408460.c2892069278@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2892069278
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in latest Hydra runs in trunk, Darwin was passing:

```
$ hydra-check mlton
Build Status for mlton.aarch64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/mlton.aarch64-darwin
✔  mlton-20210117  2025-05-16  https://hydra.nixos.org/build/297360348
✔  mlton-20210117  2025-05-05  https://hydra.nixos.org/build/296364363
✔  mlton-20210117  2025-04-14  https://hydra.nixos.org/build/294805142
✔  mlton-20210117  2025-03-23  https://hydra.nixos.org/build/293218462
✔  mlton-20210117  2025-03-13  https://hydra.nixos.org/build/292132001
✔  mlton-20210117  2025-02-21  https://hydra.nixos.org/build/290435108
✔  mlton-20210117  2025-02-07  https://hydra.nixos.org/build/288042923
✔  mlton-20210117  2025-01-20  https://hydra.nixos.org/build/285739138
✔  mlton-20210117  2024-12-23  https://hydra.nixos.org/build/282833611
✔  mlton-20210117  2024-12-17  https://hydra.nixos.org/build/282169932

$ hydra-check mlton --arch x86_64-darwin
Build Status for mlton.x86_64-darwin on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/mlton.x86_64-darwin
✔  mlton-20210117  2025-05-16  https://hydra.nixos.org/build/297360350
✔  mlton-20210117  2025-05-05  https://hydra.nixos.org/build/296364364
✔  mlton-20210117  2025-04-14  https://hydra.nixos.org/build/294805145
✔  mlton-20210117  2025-03-23  https://hydra.nixos.org/build/293218463
✔  mlton-20210117  2025-03-12  https://hydra.nixos.org/build/292132002
✔  mlton-20210117  2025-02-21  https://hydra.nixos.org/build/290435114
✔  mlton-20210117  2025-02-07  https://hydra.nixos.org/build/287976862
✔  mlton-20210117  2025-01-19  https://hydra.nixos.org/build/285888109
✔  mlton-20210117  2024-12-23  https://hydra.nixos.org/build/282743018
✔  mlton-20210117  2024-12-17  https://hydra.nixos.org/build/282172167
```
