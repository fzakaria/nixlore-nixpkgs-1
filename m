From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: add libintl dependency on FreeBSD
Date: Sun, 26 May 2024 16:07:31 +0000
Message-ID: <313893.r2079684462@nixpkgs.nixlore.dev>
In-Reply-To: <313893@nixpkgs.nixlore.dev>
References: <313893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313893#pullrequestreview-2079684462
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be good to have a `libIntlSeparateFromLibc ? stdenv.hostPlatform.libc` and use `libIntlSeparateFromLibc` in the two conditions?

Also, please add the description to the commit message
