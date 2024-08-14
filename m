From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Wed, 14 Aug 2024 14:45:56 +0000
Message-ID: <334638.c2289020728@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2289020728
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 334638` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

48 packages removed:
chatty (†0.8.4) cinny-unwrapped (†4.1.0) cinny-unwrapped (†4.1.0) fluffychat-linux (†1.20.0) fluffychat-web (†1.20.0) go-neb-unstable (†2021-07-21) gomuks (†0.3.1) heisenbridge (†1.14.6) homeassistant-test-matrix (†2024.8.1) itinerary (†23.08.5) itinerary (†24.05.2) libquotient (†0.8.2) libquotient (†0.8.2) matrix-commander (†7.6.2) maubot (†0.4.2) mautrix-discord (†0.7.0) mautrix-googlechat (†0.5.1) mautrix-meta (†0.3.2) mautrix-signal (†0.6.3) mautrix-whatsapp (†0.10.9) mtxclient (†0.10.0) neochat (†23.08.5) neochat (†24.05.2) nheko (†0.12.0) olm (†3.2.16) pantalaimon (†0.10.5) pantalaimon (†0.10.5) purple-matrix-unstable (†2019-06-06) python3.11-matrix-nio (†0.24.0) python3.11-mautrix (†0.20.6) python3.11-mautrix (†0.20.6) python3.11-python-olm (†3.2.16) python3.11-zulip (†0.9.0) python3.12-matrix-nio (†0.24.0) python3.12-maubot (†0.4.2) python3.12-mautrix (†0.20.6) python3.12-mautrix (†0.20.6) python3.12-mautrix-facebook (†0.5.1) python3.12-mautrix-telegram (†0.15.2) python3.12-opsdroid (†0.30.0) python3.12-python-olm (†3.2.16) python3.12-weechat-matrix (†0.3.0) python3.12-zulip (†0.9.0) quaternion (†0.0.96.1) quaternion (†0.0.96.1) visidata (†3.0.2) weechat-matrix-bridge-unstable (†2018-11-19) zulip-term (†0.7.0)

😢

~~Hopefully going forwards we can disable `libolm` support for as many of these as possible so that users can still use them without overriding the security warning and get E2E support with Pantalaimon (lol Pantalaimon is vulnerable too),~~ *(I no longer think this is a good idea)* or even more hopefully upstream will actually fix the issues or there’ll be an active fork, or even more hopefully these clients will move to something that actually has security support and no known vulnerabilities.
