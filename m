From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom: not notifying with enableNotifications
Date: Tue, 21 Jan 2025 22:07:05 +0000
Message-ID: <374959.c2605837297@nixpkgs.nixlore.dev>
In-Reply-To: <374959@nixpkgs.nixlore.dev>
References: <374959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374959#issuecomment-2605837297
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR #375649 for the fix by forcing DynamicUser=false when notification is enabled.
