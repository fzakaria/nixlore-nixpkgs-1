From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_thunderbird-bin-unwrapped:_115.13.0_=E2=86=92_1?= =?utf-8?q?28.1.0esr?=
Date: Sun, 25 Aug 2024 06:15:16 +0000
Message-ID: <336105.c2308672353@nixpkgs.nixlore.dev>
In-Reply-To: <336105@nixpkgs.nixlore.dev>
References: <336105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336105#issuecomment-2308672353
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit to migrate to `autoPatchelfHook`. Codes are largely borrowed from `firefox-bin`. This works on my NixOS machine.

@lovesegfault, could you review this?
