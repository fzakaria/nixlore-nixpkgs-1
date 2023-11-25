From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.32.2 -> 0.32.3
Date: Sat, 25 Nov 2023 22:04:44 +0000
Message-ID: <269325.c1826429308@nixpkgs.nixlore.dev>
In-Reply-To: <269325@nixpkgs.nixlore.dev>
References: <269325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269325#issuecomment-1826429308
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To activate support for `icu_calendar`, you can utilize:
```nix
pkgs.i3status-rust.override { withICUCalendar = true; }
```
Given that the `withICUCalendar` argument defaults to false, the default behavior of `i3status-rust` remains unchanged. You can continue using it without explicitly configuring any arguments. I've initiated #269993 for this purpose, and I'd be grateful if you could test it out.
