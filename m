From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Wed, 03 Apr 2024 19:15:55 +0000
Message-ID: <299589.c2035397441@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2035397441
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also try dropping the gfx940 and gfx941 targets as suggested here [#298388 (comment)](https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2032791130) to see if that gets us below the size limit.

I tried this as well now and it does not work either. It only gets us down to 3.1 GB.
