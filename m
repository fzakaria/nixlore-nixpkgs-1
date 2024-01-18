From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: enable-libstdcxx-time in stdcxx
Date: Thu, 18 Jan 2024 22:40:26 +0000
Message-ID: <275716.c1899334151@nixpkgs.nixlore.dev>
In-Reply-To: <275716@nixpkgs.nixlore.dev>
References: <275716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275716#issuecomment-1899334151
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @trofi!

Also, for future reference: `--enable-libstdcxx-time` fails if `!(stdenv.buildPlatform.canExecute stdenv.hostPlatform)`:

```
checking for clock_gettime... configure: error: Link tests are not allowed after GCC_NO_EXECUTABLES.
```
