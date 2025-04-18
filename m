From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewatch: 1.0.12 -> 1.2.2
Date: Fri, 18 Apr 2025 18:02:31 +0000
Message-ID: <398165.c2815946025@nixpkgs.nixlore.dev>
In-Reply-To: <398165@nixpkgs.nixlore.dev>
References: <398165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398165#issuecomment-2815946025
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `aarch64-darwin`, I get the following if I just run the executable with no arguments.
```
./results/rewatch-aarch64-darwin/bin/rewatch 

thread 'main' panicked at src/helpers.rs:175:14:
Could not find bsc.exe
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
