From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Tue, 28 May 2024 18:44:21 +0000
Message-ID: <315409.c2135896156@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2135896156
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying without `jcelerier` leads to two issues:

I get `sha256-xmPHEACIay98p5YgZyAi7NQm9vaNZwOtyZsyZWyQsJA=` as src hash.

CMake fails with:

```
CMake Error at /nix/store/q1nssraba326p2kp6627hldd2bhg254c-cmake-3.29.2/share/cmake-3.29/Modules/ExternalProject.cmake:2945 (message):
  error: could not find git for clone of libcoap-populate
```

If ossia-score needs libcoap-populate, it probably needs to be also packaged for nixpkgs, I haven't found it.
