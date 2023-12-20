From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway*: move to pkgs/by-name && swayfx: wrap like sway
Date: Wed, 20 Dec 2023 22:36:34 +0000
Message-ID: <273762.c1865234534@nixpkgs.nixlore.dev>
In-Reply-To: <273762@nixpkgs.nixlore.dev>
References: <273762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273762#issuecomment-1865234534
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> related #270013 #267261

This isn't related to #267261

Set `swayfx` to `programs.sway.package`, export any variable in `programs.sway.extraSessionCommands`, switch, reboot, check your env. The only way to fix module is change module.
