From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwc: 1.0.5 -> 1.0.7, fetch form GitHub, and disable tests
Date: Mon, 30 Sep 2024 23:41:05 +0000
Message-ID: <345069.c2384461166@nixpkgs.nixlore.dev>
In-Reply-To: <345069@nixpkgs.nixlore.dev>
References: <345069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345069#issuecomment-2384461166
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with `doCheck=true`:
```
uwc> failures:
uwc> 
uwc> ---- test_no_args_no_elastic_tabs stdout ----
uwc> thread 'test_no_args_no_elastic_tabs' panicked at tests/cli.rs:98:5:
uwc> assertion `left == right` failed
uwc>   left: 0
uwc>  right: 166
uwc> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
uwc> 
uwc> ---- test_no_args stdout ----
uwc> thread 'test_no_args' panicked at tests/cli.rs:82:5:
uwc> assertion `left == right` failed
uwc>   left: 0
uwc>  right: 166
uwc> 
uwc> 
uwc> failures:
uwc>     test_no_args
uwc>     test_no_args_no_elastic_tabs
uwc> 
uwc> test result: FAILED. 2 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 14.94s
```
