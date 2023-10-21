From: "DanTup" <DanTup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 20:23:30 +0000
Message-ID: <262188.c1773913687@nixpkgs.nixlore.dev>
In-Reply-To: <262188@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#issuecomment-1773913687
X-GitHub-Login: DanTup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info! I'm not very familiar with NixOS, so I'm not sure I understand what the reason for these two folders are:

- /nix/store/<hash>-flutter-wrapped-sdk-links/bin/flutter
- /nix/store/<hash>-flutter-wrapped-3.13.4/bin/flutter

Or why the one that appears to be the "full SDK" contains symlinks where the usual executables are. Why can't the SDK on disk be in the same layout as it would be on other platforms?
