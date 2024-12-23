From: "cptpiepmatz" <cptpiepmatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell 0.100.0 -> 0.101.0
Date: Mon, 23 Dec 2024 16:37:39 +0000
Message-ID: <367658.c2560002973@nixpkgs.nixlore.dev>
In-Reply-To: <367658@nixpkgs.nixlore.dev>
References: <367658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367658#issuecomment-2560002973
X-GitHub-Login: cptpiepmatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error
> 
> ```
> error: couldn't read `./syntaxes/nushell/nushell.sublime-syntax`: No such file or directory (os error 2)
>  --> build.rs:7:30
>   |
> 7 | const NUSHELL_SYNTAX: &str = include_str!("./syntaxes/nushell/nushell.sublime-syntax");
>   |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   |
>   = note: this error originates in the macro `include_str` (in Nightly builds, run with -Z macro-backtrace for more info)
> 
> error: could not compile `nu_plugin_highlight` (build script) due to 1 previous error
> warning: build failed, waiting for other jobs to finish..
> ```

It's a git submodule that is missing here, you probably have to update that first.
