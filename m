From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: be nicer when overrideAttrs clears passthru
Date: Wed, 04 Sep 2024 07:59:55 +0000
Message-ID: <339042.c2328177810@nixpkgs.nixlore.dev>
In-Reply-To: <339042@nixpkgs.nixlore.dev>
References: <339042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339042#issuecomment-2328177810
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before an overlay in the form of:
> 
> ```nix
> package.overrideAttrs (old: {
>   passthru = {};
> })
> ```

Just out of curiosity why would you apply that overlay?
