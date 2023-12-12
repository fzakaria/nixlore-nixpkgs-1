From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openrazer: add additional battery notifier options
Date: Tue, 12 Dec 2023 16:29:02 +0000
Message-ID: <273761.r1777951622@nixpkgs.nixlore.dev>
In-Reply-To: <273761@nixpkgs.nixlore.dev>
References: <273761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273761#pullrequestreview-1777951622
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Given the module's current style, it might be more coherent/idiomatic to have `mouseBatteryNotifier` (or just `batteryNotifier`?) be an attrset with `{ enable, frequency, percentage }`.

Moreover, the [currently-recommended approach] would be to have `openrazer.settings` be a Nix representation of the config file, which can be populated from other options.

[currently-recommended approach]: https://nixos.org/manual/nixos/unstable/#sec-settings-options
