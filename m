From: "JumpIn-Git" <JumpIn-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydralauncher: init at 3.2.3
Date: Mon, 03 Mar 2025 08:51:04 +0000
Message-ID: <347781.c2693660228@nixpkgs.nixlore.dev>
In-Reply-To: <347781@nixpkgs.nixlore.dev>
References: <347781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347781#issuecomment-2693660228
X-GitHub-Login: JumpIn-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The application doesn't run on my system:
> 
> ```
> ❯ /nix/store/yxjgmj2iriqff8lm71gwcqgsr1fymrn1-hydralauncher-3.2.2/bin/hydralauncher 
> sqlite does not support inserting default values. Set the `useNullAsDefault` flag to hide this warning. (see docs https://knexjs.org/guide/query-builder.html#insert).
> /nix/store/4xk9gzj5anmsz03qiiih0yixy3xaxxim-hydralauncher-3.2.2-extracted/resources/aria2/aria2c: error while loading shared libraries: libaria2.so.0: cannot open shared object file: No such file or directory
> downloadsToSeed []
> 07:53:13.465 (main)         › APPIMAGE env is not defined, current application is not an AppImage
> 07:53:13.467 (main)         › Check for updates result: null
> 07:53:13.467                › Unhandled rejection Error: No process running on port
>     at /nix/store/4xk9gzj5anmsz03qiiih0yixy3xaxxim-hydralauncher-3.2.2-extracted/resources/app.asar/node_modules/kill-port/index.js:40:49
>     at async file:///nix/store/4xk9gzj5anmsz03qiiih0yixy3xaxxim-hydralauncher-3.2.2-extracted/resources/app.asar/out/main/index.js:18668:5
>  * Serving Flask app '__main__hydra_python_rpc'
>  * Debug mode: off
> 07:53:13.639 (python-rpc)   › WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
>  * Running on all addresses (0.0.0.0)
>  * Running on http://127.0.0.1:8084
>  * Running on http://10.10.10.2:8084
> Press CTRL+C to quit
> 
> 07:53:14.989 (python-rpc)   › 127.0.0.1 - - [03/Mar/2025 07:53:14] "GET /status HTTP/1.1" 200 -
> 
> 07:53:14.991 (python-rpc)   › 127.0.0.1 - - [03/Mar/2025 07:53:14] "GET /seed-status HTTP/1.1" 200 -
> 
> 07:53:16.498 (python-rpc)   › 127.0.0.1 - - [03/Mar/2025 07:53:16] "GET /status HTTP/1.1" 200 -
> ```
> 
> (the `python-rpc` messages keep going, but no window appears)

maybe its running in the background, check your status bar
