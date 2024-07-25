From: "NicGrimpe" <NicGrimpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jack: Fix jack-session init script
Date: Thu, 25 Jul 2024 02:14:18 +0000
Message-ID: <329784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329784
X-GitHub-Login: NicGrimpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path of the jack_wait executable in the jack-session script was not a store path for no apparent reason.

- Built on platform(s)
  - [ x ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329784
base-commit: da6d061bbef909f4cef08f81b27a093a519a473e
