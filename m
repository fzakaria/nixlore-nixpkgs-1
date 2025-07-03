From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 09:26:43 +0000
Message-ID: <411958.c3031553272@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031553272
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When building `postgresql_18` on `x86_64-linux`, I currently get
> 
> ```
> postgresql-18beta> # All 13 tests passed.
> postgresql-18beta> TAP tests not enabled. Try configuring with --enable-tap-tests
> postgresql-18beta> make[2]: Leaving directory '/build/source/contrib/test_decoding'
> postgresql-18beta> make[1]: Leaving directory '/build/source/contrib'
> error: builder for '/nix/store/9icsimpaxkb4qgy8r7n3ipj9d8cv35vv-postgresql-18beta1.drv' failed with exit code 2;
> ```
> 
> am I missing something? oO

I can see the `TAP tests not enabled. Try configuring with --enable-tap-tests` in my successful build as well. I assume this is not what caused a failure for you.
