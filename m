From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.9.8 -> 0.10.0
Date: Tue, 01 Oct 2024 20:00:42 +0000
Message-ID: <345613.c2386947814@nixpkgs.nixlore.dev>
In-Reply-To: <345613@nixpkgs.nixlore.dev>
References: <345613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345613#issuecomment-2386947814
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme

@momeemt
Sorry, I haven't darwin to test, but your error looks like [that](https://github.com/curl/curl/issues/10702) and seems not related to kcl itself, more like to ca-bundle? 

Edit2: I found almost the same error for macos nix [here](https://github.com/NixOS/nixpkgs/issues/337982)
