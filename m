From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bundletool` relies on dynamically linked executables
Date: Fri, 12 Apr 2024 01:26:15 +0000
Message-ID: <303505.c2050804154@nixpkgs.nixlore.dev>
In-Reply-To: <303505@nixpkgs.nixlore.dev>
References: <303505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303505#issuecomment-2050804154
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.nixos.org/wiki/Android#gradlew mentions overriding this offending `aapt2` binary for gradlew. I am guessing something similar has to be done for `bundletool`.
