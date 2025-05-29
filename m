From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meowpdf: 1.0.0 -> 1.1.0
Date: Thu, 29 May 2025 00:09:50 +0000
Message-ID: <411872.c2917882902@nixpkgs.nixlore.dev>
In-Reply-To: <411872@nixpkgs.nixlore.dev>
References: <411872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411872#issuecomment-2917882902
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue: 
```
thread 'main' panicked at src/main.rs:77:50:
Could not load config: "Could not parse config file: TOML parse error at line 2, column 1\n  |\n2 | [viewer]\n  | ^^^^^^^^\nmissing field `scale_min`\n"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
fish: Job 1, '/nix/store/133g680kz1z8pdkjvpz8…' terminated by signal SIGABRT (Abort)
```
