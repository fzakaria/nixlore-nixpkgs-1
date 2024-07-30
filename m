From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (future) mesa: 24.2.0(-rc1) derivation/usage needs attention
Date: Tue, 30 Jul 2024 02:49:39 +0000
Message-ID: <330997.c2257356380@nixpkgs.nixlore.dev>
In-Reply-To: <330997@nixpkgs.nixlore.dev>
References: <330997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330997#issuecomment-2257356380
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.supergoodcode.com/long-road-to-DRIL/ explains what dril is meant to do

Also, great news:

> How many of you have gotten the error `DRI driver not from this Mesa build` when trying to use your custom Mesa build?
>
> With this MR, that error is going away. Permanently. Now you can have as many Mesa builds on your system as you want. No longer do you need to set `LIBGL_DRIVERS_PATH` for any reason.
