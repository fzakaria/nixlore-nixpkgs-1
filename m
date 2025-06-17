From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] linphone: 5.1.2 -> 5.2.6
Date: Tue, 17 Jun 2025 09:49:07 +0000
Message-ID: <414360.c2979698105@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360#issuecomment-2979698105
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mbedtls 2 won't receive any more updates (see [release notes 2.28.10](https://github.com/Mbed-TLS/mbedtls/releases/tag/mbedtls-2.28.10))

Here's a support matrix:
| Linphone SDK \ MbedTLS | v2 | v3 |
|--------|--------|--------|
| sdk <5.2 | ✅  | ❌ |
| sdk 5.3 | ✅ | ✅ |
| sdk >5.4 | ❌ | ✅ |
