From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cubiomes-viewer: add darwin support
Date: Sat, 23 Aug 2025 11:46:11 +0000
Message-ID: <424754.r3147846470@nixpkgs.nixlore.dev>
In-Reply-To: <424754@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754#pullrequestreview-3147846470
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and tested the application on Darwin (aarch64 and x86_64). The app seems to run as expected. I tested a couple of different map seeds and was able to navigate the map as expected.

Notably the app has no icon, and no defined app name, etc. However this seems to be a consequence of the lack of Qt5 config from source, rather than something nix specific.

---
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424754`
Commit: `9d7f575f686ea1d4bfef6dfcba28263fc09a238b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cubiomes-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cubiomes-viewer

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cubiomes-viewer

---

### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cubiomes-viewer

---

## Reference Screenshots

https://github.com/user-attachments/assets/2161cc04-00a5-4662-9e40-b121e65edddd
https://github.com/user-attachments/assets/14327f62-3619-4946-993b-b26dfdb1ac91
https://github.com/user-attachments/assets/6249ea34-2487-47e3-8a03-583a960cf343
https://github.com/user-attachments/assets/54ea1f47-f54b-4650-bd68-99a45abacda1
