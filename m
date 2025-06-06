From: "skf-funzt" <skf-funzt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium,google-chrome: download view on non-NixOS Linux causes crash
Date: Fri, 06 Jun 2025 07:13:28 +0000
Message-ID: <413500.c2948319958@nixpkgs.nixlore.dev>
In-Reply-To: <413500@nixpkgs.nixlore.dev>
References: <413500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413500#issuecomment-2948319958
X-GitHub-Login: skf-funzt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)`
> 
> This sort of error can happen when using more involved graphical programs under non-NixOS. Even if this particular crash you reported wouldn't exist, you wouldn't have GPU hardware acceleration in chromium anyway. If you are curious, you can type `chrome://gpu` into your address bar and check that for yourself.
> 
> If you really want to use chromium and alike from nixpkgs under non-NixOS, you can follow and use the currently unmerged PR over in [nix-community/nixGL#190](https://github.com/nix-community/nixGL/pull/190), which should fix this issue for you.
> 
> Or, you know, use the chromium provided by your distribution instead.
> 
> Hope that makes sense. Closing.

Thank you very much. I wasn't able to find this issue on my own, but this was what I was looking for.
