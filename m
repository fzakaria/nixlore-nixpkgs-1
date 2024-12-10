From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Binance
Date: Tue, 10 Dec 2024 03:28:02 +0000
Message-ID: <302179.c2530174381@nixpkgs.nixlore.dev>
In-Reply-To: <302179@nixpkgs.nixlore.dev>
References: <302179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302179#issuecomment-2530174381
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still massively outdated. Extract the deb file and then the `data.tar.*` within it, then run `strings opt/Binance/binance | grep 'Electron v'`:
> 
> ```
> Electron v26.6.10
> ```
> 
> To make this clearer, we're currently on electron 33, and v26 was EOL from the beginning of this year: https://endoflife.date/electron

How do you install `strings` command?
