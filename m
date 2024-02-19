From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build with ffmpeg-full
Date: Mon, 19 Feb 2024 17:17:30 +0000
Message-ID: <289984.c1952909799@nixpkgs.nixlore.dev>
In-Reply-To: <289984@nixpkgs.nixlore.dev>
References: <289984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289984#issuecomment-1952909799
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix store diff-closures ./before ./after                                                           ffmpeg: +9.8 KiB
jansson: ∅ → 2.14, +112.7 KiB
ldb: ∅ → 2.8.0, +852.1 KiB
libarchive: ∅ → 3.7.2, +883.6 KiB
libbsd-unstable: ∅ → 2023-04-29, +100.0 KiB
libmd: ∅ → 1.1.0, +125.7 KiB
liburing: ∅ → 2.5, +154.8 KiB
libxcrypt: +230.2 KiB
popt: ∅ → 1.19, +186.9 KiB
python3: +118413.4 KiB
python3.11-dnspython: ∅ → 2.4.2, +3581.2 KiB
python3.11-markdown: ∅ → 3.5.1, +1065.0 KiB
samba: ∅ → 4.19.4, +77907.0 KiB
talloc: ∅ → 2.4.2, +325.4 KiB
tdb: ∅ → 1.4.10, +276.9 KiB
tevent: ∅ → 0.16.0, +243.6 KiB
```

oof
