From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.83.0 -> 0.84.0
Date: Wed, 07 Feb 2024 21:05:21 +0000
Message-ID: <287057.c1932898866@nixpkgs.nixlore.dev>
In-Reply-To: <287057@nixpkgs.nixlore.dev>
References: <287057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287057#issuecomment-1932898866
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not an issue specific to this change but there are a bunch of messages
```console
Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
```
perhaps libGL needs to get added to the `nwEnv` ?
