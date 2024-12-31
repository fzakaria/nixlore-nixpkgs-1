From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edencommon: skip flaky test on darwin
Date: Tue, 31 Dec 2024 15:17:07 +0000
Message-ID: <369477.r2526544827@nixpkgs.nixlore.dev>
In-Reply-To: <369477@nixpkgs.nixlore.dev>
References: <369477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369477#pullrequestreview-2526544827
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This would need sending to `staging` due to the Linux rebuilds. Those could be avoided with gross hacks but it’s probably not worth it.

Do we know for sure this is only flaky on Darwin? It might be worth just disabling unconditionally if not. (But I don’t mind just turning it off on Darwin and reassessing if it ends up failing on Linux too.)
