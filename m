From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pygeoip: drop
Date: Mon, 29 Jul 2024 11:59:28 +0000
Message-ID: <330509.c2255741179@nixpkgs.nixlore.dev>
In-Reply-To: <330509@nixpkgs.nixlore.dev>
References: <330509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330509#issuecomment-2255741179
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please remove `sopel-help` from `sopel`'s dependencies, since `sopel` doesn't directly depend on `sopel-help`. [github.com/search?q=repo%3Asopel-irc%2Fsopel+sopel_help&type=code](https://github.com/search?q=repo%3Asopel-irc%2Fsopel+sopel_help&type=code)

I added it because of:
```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sopel-8.0.0-py3-none-any.whl
  - sopel-help not installed
```
