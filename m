From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Mon, 11 Mar 2024 21:09:28 +0000
Message-ID: <294931.c1989449285@nixpkgs.nixlore.dev>
In-Reply-To: <294931@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#issuecomment-1989449285
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found this:
> 
> ```nix
>  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
>     CoreServices SystemConfiguration
>   ]);
> ```
> 
> Does this help? How can I test?

Just commit your changes and the CI will do the rest.
