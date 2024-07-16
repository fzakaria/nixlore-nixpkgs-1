From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: unstable-2020-06-12 -> 3.35-unstable-2024-06-13, fix tests, move to by-name
Date: Tue, 16 Jul 2024 15:47:51 +0000
Message-ID: <327430.c2231276054@nixpkgs.nixlore.dev>
In-Reply-To: <327430@nixpkgs.nixlore.dev>
References: <327430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327430#issuecomment-2231276054
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working fine:

```
[nix-shell:~/.cache/nixpkgs-review/pr-327430]$ ./results/i3pystatus/bin/i3pystatus
{"version": 1, "click_events": true}
[
[{"full_text": "Tue 16 Jul 16:46:58", "urgent": false, "name": "i3pystatus.clock.Clock", "instance": "133082092517616", "markup": "none"}]
,[{"full_text": "Tue 16 Jul 16:46:59", "urgent": false, "name": "i3pystatus.clock.Clock", "instance": "133082092517616", "markup": "none"}]
,[{"full_text": "Tue 16 Jul 16:47:00", "urgent": false, "name": "i3pystatus.clock.Clock", "instance": "133082092517616", "markup": "none"}]
,[{"full_text": "Tue 16 Jul 16:47:01", "urgent": false, "name": "i3pystatus.clock.Clock", "instance": "133082092517616", "markup": "none"}]
,[{"full_text": "Tue 16 Jul 16:47:02", "urgent": false, "name": "i3pystatus.clock.Clock", "instance": "133082092517616", "markup": "none"}]
```
