From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking pkg-config provides
Date: Sat, 14 Jan 2023 22:27:46 +0000
Message-ID: <295047.c1988801392@nixpkgs.nixlore.dev>
In-Reply-To: <295047@nixpkgs.nixlore.dev>
References: <295047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295047#issuecomment-1988801392
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-index can be used to find all the pc files 

```
nix-locate --regex --top-level '/lib/pkgconfig/.*.pc'
```

The output format is
```
abseil-cpp.out                                      502 r /nix/store/wsi5wc7qhmix5f6aiz6p1yyhnhcwrdrp-abseil-cpp-20210324.2/lib/pkgconfig/absl_wyhash.pc
```
