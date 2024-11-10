From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcipy: init at 0.6.0
Date: Sun, 10 Nov 2024 17:49:02 +0000
Message-ID: <341906.c2466824640@nixpkgs.nixlore.dev>
In-Reply-To: <341906@nixpkgs.nixlore.dev>
References: <341906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341906#issuecomment-2466824640
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests fail on aarch64-linux
> 
> ```
> tests/test_aperture.py ................................................. [ 13%]
> .............s.s..............                                           [ 21%]
> tests/test_atmosphere.py .s.s.s.s......                                  [ 25%]
> tests/test_config.py .                                                   [ 26%]
> tests/test_coronagraphy.py ........Fatal Python error: Aborted
> ```
> 
> Please mark as broken or fix

I'm neither a developer of the project nor do I have arm64 hardware to check and debug the problem, so I can't fix it.
Therefore I marked the package as broken on arm64 for now and created an [issue](https://github.com/ehpor/hcipy/issues/241) on the upstream project.
