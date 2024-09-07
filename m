From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 10:31:20 +0000
Message-ID: <340125.c2335145844@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2335145844
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Instead of wrapping the program, patching the desktop file would be a better approach: OSU_EXTERNAL_UPDATE_PROVIDER=1 osu!

@stepbrobd Is there a specific reason patching the desktop file is better other than less code? Some people (including myself) don't use desktop files and just run the binary via rofi/dmenu/terminal.

Also thanks for confirming `OSU_EXTERNAL_UPDATE_PROVIDER=1` variable does exactly what we want :)
