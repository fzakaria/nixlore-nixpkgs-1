From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Thu, 17 Oct 2024 01:03:12 +0000
Message-ID: <348903.c2418274136@nixpkgs.nixlore.dev>
In-Reply-To: <348903@nixpkgs.nixlore.dev>
References: <348903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348903#issuecomment-2418274136
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to @unkn's overlay example above, I added this in the new attrset for `my_gslang`:

``` nix
    cmakeFlags = [];
```

This effectively reverses the mentioned commit https://github.com/NixOS/nixpkgs/commit/c3948c21ef00fbf8ef02f3c2922e84ba72e8a62b.  I had to do this to get it to work again.  I didn't test if the rest of the overlay was necessary for me after adding this line.
