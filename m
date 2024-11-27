From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtwayland: propagate wayland
Date: Wed, 27 Nov 2024 12:00:08 +0000
Message-ID: <359559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359559
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some dependencies like telegram-desktop require it.

## Things done

- Built on platform(s)
  - [x] x86_64-linux (on staging where GCC 14 is the default)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

(previously this PR contained a patch to telegram-desktop)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359559
base-commit: 6f40e94649da76db480f1cb67831f283848d5f33
