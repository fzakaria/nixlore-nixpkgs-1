From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Wed, 07 Feb 2024 08:48:42 +0000
Message-ID: <283431.c1931550132@nixpkgs.nixlore.dev>
In-Reply-To: <283431@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#issuecomment-1931550132
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for your contribution!
> 
> Given the age of this package, its unmaintained unfree status and other inconsistencies (see my other comments), I have some doubts about adding this to nixpkgs. Can you please elaborate a bit on why you think this should be included?

If you start Kstars and want to use the CCD simulators for testing and tuning the focusing or guiding capabilities of Ekos, you need this version of GSC. It provides a stable star catalog used for years. 

Here's the source code that is using GSC into the INDI library that is used by EKOS: https://github.com/indilib/indi/blob/master/drivers/ccd/ccd_simulator.cpp
