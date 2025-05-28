From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: no hardware acceleration for nvidia
Date: Wed, 28 May 2025 15:06:47 +0000
Message-ID: <401907.c2916695195@nixpkgs.nixlore.dev>
In-Reply-To: <401907@nixpkgs.nixlore.dev>
References: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907#issuecomment-2916695195
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update, it was NOT fixed in [#378184](https://github.com/NixOS/nixpkgs/pull/378184) after testing
> 
> This is because of Ozone afaik
> 
> Disabling Ozone for Wayland will cause resizing issues that make the browser unusable without a restart - but you will get some hardware acceleration features
> 
> Enabling ozone makes the browser stable again but you lose all hardware acceleration and are left with software encoding and no webGPU things for 3.js and the like.

I couldn't reproduce your issue with resizing on KDE + Brave + ozone=wayland with hardware acceleration. 
Can you write step by step how to trigger this bug?
