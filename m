From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lenovo-legion_0.0.12_=E2=86=92_current_mast?= =?utf-8?q?er?=
Date: Sun, 13 Oct 2024 01:25:10 +0000
Message-ID: <348022.c2408775064@nixpkgs.nixlore.dev>
In-Reply-To: <348022@nixpkgs.nixlore.dev>
References: <348022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348022#issuecomment-2408775064
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'll try to work on it... the v0.0.18 isn't a release yet, its a tag though

i started to experience with kernel 6.11 ```/build/source/kernel_module/legion-laptop.c:6058:19: error: initialization of 'void (*)(struct platform_device *)' from incompatible pointer type 'int (*)(struct platform_device *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >  6058 |         .remove = legion_remove,```
