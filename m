From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Sat, 03 Jan 2026 20:59:02 +0000
Message-ID: <329135.c3707352553@nixpkgs.nixlore.dev>
In-Reply-To: <329135@nixpkgs.nixlore.dev>
References: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135#issuecomment-3707352553
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IDK, the entire interface kinda sucks and the UX is meh, for example:

(yubikey not plugged in)
1. Prompts to enter pin
2. I enter pin
3. Fails or emegency because missing yubikey
4. I plug in yubikey
5. I spam enter
6. decrypts properly

so there's a bit of a delay if you forget to enter the yubikey, and sometimes requires pressing enter multiple times. I wouldn't be surprised if there are more bugs out there.
