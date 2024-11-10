From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-language-server: move to by-name; clean derivation
Date: Sun, 10 Nov 2024 21:16:50 +0000
Message-ID: <355032.c2466921073@nixpkgs.nixlore.dev>
In-Reply-To: <355032@nixpkgs.nixlore.dev>
References: <355032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355032#issuecomment-2466921073
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add these to the darwin patch
> 
> ```shell
>       substituteInPlace compile/ninja/macos.ninja \
>         --replace-fail "ditto" "rsync -a"
> 
>       substituteInPlace scripts/writer.lua \
>         --replace-fail "ditto" "rsync -a"
> ```

This part is what will fix the ditto error
