From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Mon, 12 May 2025 15:46:51 +0000
Message-ID: <406106.c2873087884@nixpkgs.nixlore.dev>
In-Reply-To: <406106@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#issuecomment-2873087884
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like the `-u` unicode test pattern option could be used:

```
nixpkgs on  direwolf-refactor [$]
❯ result/bin/direwolf -u
Dire Wolf DEVELOPMENT version 1.8 D (Jan  1 1980)
Includes optional support for:  gpsd hamlib cm108-ptt

  UTF-8 test string: mañana ° Füße
```
