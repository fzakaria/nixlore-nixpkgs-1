From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpufrequtils
Date: Mon, 07 Oct 2024 02:24:37 +0000
Message-ID: <346792.c2395764096@nixpkgs.nixlore.dev>
In-Reply-To: <346792@nixpkgs.nixlore.dev>
References: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792#issuecomment-2395764096
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I get the paranoia, I'm willing to bet on upgrading CI machine and new version of `tar` generating different output for the same input. On the other hand
```
$ gpg --verify cpufrequtils-008.tar.sign cpufrequtils-008.tar.xz 
gpg: Signature made Sun 07 Jun 2015 08:08:26 AM MDT
gpg:                using RSA key 0x9A9760894C8DA30D
gpg: BAD signature from "Dominik Brodowski <mail@dominikbrodowski.net>" [unknown]
```
