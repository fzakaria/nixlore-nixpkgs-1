From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-gra: 0.6.0 -> 0.6.2; karlender: 0.10.4 -> 0.10.11
Date: Wed, 13 Nov 2024 07:18:29 +0000
Message-ID: <355603.c2472668289@nixpkgs.nixlore.dev>
In-Reply-To: <355603@nixpkgs.nixlore.dev>
References: <355603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355603#issuecomment-2472668289
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails, will look into it soon
```
karlender> error: couldn't read `src/../target/gra-gen/compiled.gresource`: No such file or directory (os error 2)
karlender>    --> src/main.rs:272:26
karlender>     |
karlender> 272 |     let resource_bytes = include_bytes!("../target/gra-gen/compiled.gresource");
karlender>     |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
karlender>     |
karlender>     = note: this error originates in the macro `include_bytes` (in Nightly builds, run with -Z macro-backtrace for more info)
karlender> 
karlender> error: could not compile `karlender` (bin "karlender") due to 1 previous error
```
