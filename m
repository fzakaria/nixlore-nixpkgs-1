From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: add and enable passkeys build option
Date: Sat, 30 Mar 2024 15:15:17 +0000
Message-ID: <298463.c2028108552@nixpkgs.nixlore.dev>
In-Reply-To: <298463@nixpkgs.nixlore.dev>
References: <298463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298463#issuecomment-2028108552
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's meant to be used with the browser extension. There is an option in the extension's settings that may need to be enabled. The KeePassXC manual has [a section on passkey use](https://keepassxc.org/docs/KeePassXC_UserGuide#_passkeys) that shows how it should work.

I've tested it with Firefox on nixos-unstable, and it seems to work fine (that is, I tried some demos, like the one on <https://webauthn.io>)
