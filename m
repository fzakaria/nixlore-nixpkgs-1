From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: hash mismatch in fixed-output derivation for spotify-1.2.64.408 aarch64
Date: Wed, 28 May 2025 18:16:40 +0000
Message-ID: <411745.c2917211975@nixpkgs.nixlore.dev>
In-Reply-To: <411745@nixpkgs.nixlore.dev>
References: <411745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411745#issuecomment-2917211975
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is curious as those hashes were working when I checked the latest PR: https://github.com/NixOS/nixpkgs/pull/409788

It looks like it's downloading the wrong version?
I've fetched the `aarch64-darwin` at https://web.archive.org/web/20250522123639/https://download.scdn.co/SpotifyARM64.dmg, and this is what I see from the `Info.plist` inside:

From the About menu also:
```
macOS (Apple Silicon)
1.2.60.564.gcc6305cb
```

![Image](https://github.com/user-attachments/assets/5e889fbf-a530-46b3-b9c4-2e115d0f7c01)
