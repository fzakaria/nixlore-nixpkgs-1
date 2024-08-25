From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: replace unlicensed Apple emoji
Date: Sun, 25 Aug 2024 07:25:36 +0000
Message-ID: <337161.rc1730273133@nixpkgs.nixlore.dev>
In-Reply-To: <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
References: <337161@nixpkgs.nixlore.dev> <337161.patch.98648422e8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337161#discussion_r1730273133
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py b/pkgs/applications/networking/instant-messengers/signal-desktop/copy-noto-emoji.py
> @@ -0,0 +1,115 @@
> [...]
> +
> +import json
> +import shutil
> +import sys
> +from pathlib import Path
> +
> +
> +def signal_name_to_emoji(signal_emoji_name):

```suggestion
def signal_name_to_emoji(signal_emoji_name: str) -> str:
```
