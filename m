From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_11: mark as broken
Date: Mon, 31 Mar 2025 19:52:59 +0000
Message-ID: <394996.c2767250351@nixpkgs.nixlore.dev>
In-Reply-To: <394996@nixpkgs.nixlore.dev>
References: <394996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394996#issuecomment-2767250351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% , hydra-check --arch x86_64-linux zig_0_11
Build Status for zig_0_11.x86_64-linux on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/zig_0_11.x86_64-linux
✖ (Failed)  zig-0.11.0  2025-03-23  https://hydra.nixos.org/build/293357578
✖ (Failed)  zig-0.11.0  2025-03-13  https://hydra.nixos.org/build/292270712
✖ (Failed)  zig-0.11.0  2025-03-05  https://hydra.nixos.org/build/291790725
✖ (Failed)  zig-0.11.0  2025-02-23  https://hydra.nixos.org/build/290572477
✖ (Failed)  zig-0.11.0  2025-02-07  https://hydra.nixos.org/build/287980813
✖ (Failed)  zig-0.11.0  2025-02-06  https://hydra.nixos.org/build/287686256
✖ (Failed)  zig-0.11.0  2025-01-19  https://hydra.nixos.org/build/285790441
✖ (Failed)  zig-0.11.0  2025-01-15  https://hydra.nixos.org/build/282805348
✔           zig-0.11.0  2024-12-03  https://hydra.nixos.org/build/280969991
✔           zig-0.11.0  2024-11-15  https://hydra.nixos.org/build/278442484
```
