From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 05 Nov 2024 13:59:08 +0000
Message-ID: <318552.c2457254177@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#issuecomment-2457254177
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not building on Darwin:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 318552`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- doomsday-engine
- doomsday-engine_3

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- doomsday-engine
- doomsday-engine_3

In both builds, it fails to find the `glib-2.0` dependency.

![image](https://github.com/user-attachments/assets/882f5155-979e-47e0-98dd-3b3a1702414f)
