From: "LeonHellqvist" <LeonHellqvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Thu, 24 Apr 2025 15:59:08 +0000
Message-ID: <395096.c2828137520@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2828137520
X-GitHub-Login: LeonHellqvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying @tiecia approach I just got this:
```
Could not start dynamically linked executable: /home/user/.flutter-sdk/flutter/bin/cache/dart-sdk/bin/dart
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box.
```
Is there any timeline for when a fix might be ready for the official package?
