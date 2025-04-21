From: "tiecia" <tiecia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Mon, 21 Apr 2025 23:23:07 +0000
Message-ID: <395096.c2819692133@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2819692133
X-GitHub-Login: tiecia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get around this by letting the VSCode flutter plugin download the flutter SDK to my home directory then pointing `FLUTTER_ROOT` to it.

https://github.com/tiecia/flutter-playground/blob/main/flake.nix
