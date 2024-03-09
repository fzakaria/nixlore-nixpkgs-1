From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-enum: 0.8.2 -> 0.9.5
Date: Sat, 09 Mar 2024 19:16:11 +0000
Message-ID: <294551.c1986953024@nixpkgs.nixlore.dev>
In-Reply-To: <294551@nixpkgs.nixlore.dev>
References: <294551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294551#issuecomment-1986953024
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, something is still wrong.
The old derivation contained the following:
```
include  lib  share
```
while the new one contains:
```
include  nixstoreyxyp0l312bpmxrjiy4xwv8i0wwmlx3vf-magic-enum-0.9.5lib  share
```

So there is obviously some CMake magic that is escaping the `/` from the output path...
