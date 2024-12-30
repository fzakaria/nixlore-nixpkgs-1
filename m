From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] home-assistant: pydantic 2.x
Date: Mon, 30 Dec 2024 12:49:47 +0000
Message-ID: <369388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369388
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home Assistant updated to pydantic 2.10.3 https://github.com/home-assistant/core/pull/131963

This should be included once HA 2025.1.0 is in nixpkgs.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

All component tests except `lametric` `fronius` `peco` `youtube` `zwave_js` `stream` `home_connect` `sensor` `ollama` pass.
`lametric`, `peco` will be fixed in HA 2025.1.0.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/369388
base-commit: e7344062a548594feadbccc661322ed5d079ed92
