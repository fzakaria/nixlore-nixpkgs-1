From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.13.1 -> 5.14.3
Date: Mon, 12 May 2025 00:09:28 +0000
Message-ID: <405944.c2870334830@nixpkgs.nixlore.dev>
In-Reply-To: <405944@nixpkgs.nixlore.dev>
References: <405944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405944#issuecomment-2870334830
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self: there are some upcoming PRs which will fix both namespacing issues:

- https://github.com/desktop-app/cmake_helpers/pull/396
- https://github.com/telegramdesktop/tdesktop/pull/29291
- https://github.com/desktop-app/cmake_helpers/pull/394

When both get merged and released, remove the `tde2e` -> `Td` and the `lz4` -> `LZ4` as they will both get upstreamed.
