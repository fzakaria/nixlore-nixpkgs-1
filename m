From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/earlyoom: fix desktop notification and add tests
Date: Tue, 21 Jan 2025 23:23:01 +0000
Message-ID: <375649.r2565866037@nixpkgs.nixlore.dev>
In-Reply-To: <375649@nixpkgs.nixlore.dev>
References: <375649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375649#pullrequestreview-2565866037
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! This looks really good. Small nits about a dbus-broker workaround that allows keeping `DynamicUser = true` (which is marginally more secure, I guess).
