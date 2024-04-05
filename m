From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Fri, 05 Apr 2024 13:30:08 +0000
Message-ID: <292338.c2039812063@nixpkgs.nixlore.dev>
In-Reply-To: <292338@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#issuecomment-2039812063
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had this on a non-nvidia machine 
```
(ins)➜ gpustat
thread 'main' panicked at src/data/mod.rs:17:33:
called `Result::unwrap()` on an `Err` value: LibloadingError(DlOpen { desc: "libnvidia-ml.so: cannot open shared object file: No such file or directory" })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
worked beautifully on a machine with an RTX3060
