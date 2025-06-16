From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 14.2.0 -> 14.4.2
Date: Mon, 16 Jun 2025 09:32:44 +0000
Message-ID: <414385.r2931342826@nixpkgs.nixlore.dev>
In-Reply-To: <414385@nixpkgs.nixlore.dev>
References: <414385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414385#pullrequestreview-2931342826
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

download works now but executing mediathek now yields the following error:

```
❯ /nix/store/chda6zqiizddwhk14kwisr8ra2ynj8b9-mediathekview-14.3.1/bin/mediathek
Error: LinkageError occurred while loading main class mediathek.Main
        java.lang.UnsupportedClassVersionError: mediathek/Main has been compiled by a more recent version of the Java Runtime (class file version 67.0), this version of the Java Runtime only recognizes class file versions up to 65.0
```
