From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set `services.scrutiny.collector.enable` to `true` by default if Scrutiny is enabled
Date: Fri, 21 Jun 2024 01:39:12 +0000
Message-ID: <321388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321388
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit confusing to have Scrutiny be basically broken by default, because the collector systemd unit isn't enabled, so it isn't scanning any drives. Shouldn't this be enabled by default if `services.scrutiny.enable` is `true`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321388
