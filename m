From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpaper: 0.5.0 -> 0.6.0
Date: Thu, 18 Jan 2024 20:37:35 +0000
Message-ID: <278364.c1899168944@nixpkgs.nixlore.dev>
In-Reply-To: <278364@nixpkgs.nixlore.dev>
References: <278364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278364#issuecomment-1899168944
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `hyprlang` commit is the same, I made sure of that. Probably why it doesn't trigger a conflict.

ok -- `nixpkgs-review` did the right thing too -- no merge conflicts.

however, the aarch64-linux build is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.278364&attempt_id=50b4a72f-6e40-4597-bbe4-3dfcc1424c92)
```console
/nix/store/wjkn3fmykn68rbpnamj9kzgw263xcga2-binutils-2.40/bin/ld: /nix/store/hddv2aciqs8k8pza6nsrhxki3ri60n1p-hyprlang-0.2.1/lib/libhyprlang.so: undefined reference to `std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace_cold(char*, unsigned long, char const*, unsigned long, unsigned long)@GLIBCXX_3.4.31'
```
