From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Fri, 01 Nov 2024 16:28:52 +0000
Message-ID: <352621.c2452175164@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#issuecomment-2452175164
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try:
> 
> ```
> sudo yabai --uninstall-sa
> sudo yabai --load-sa
> ```
> 
> and reboot.
> 
> You may be running a cached version? Check `/Library/ScriptingAdditions/yabai.osax/Contents/MacOS/loader`.

Ah yeah, looks like the ./result/bin/yabai --uninstall-sa wasn't actually removing it... running the old version --uninstall-sa worked to remove it and then running ./result/bin/yabai --load-sa loads that different version of it that doesn't work..
