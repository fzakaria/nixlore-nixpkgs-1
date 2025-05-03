From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcov: init at 1.16
Date: Sat, 03 May 2025 13:13:37 +0000
Message-ID: <393729.c2848623399@nixpkgs.nixlore.dev>
In-Reply-To: <393729@nixpkgs.nixlore.dev>
References: <393729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393729#issuecomment-2848623399
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[0.004s] [info]: Found 0 coverage files (.gcda)
[0.003s] [info]: Spawned 0 gcov processes, each processing at most 5 coverage files
Traceback (most recent call last):
  File "/nix/store/y0yamwmyk2p8h37hd9hfg3khnvjfhkln-python3.12-fastcov-1.16/bin/.fastcov-wrapped", line 1072, in <module>
    main()
  File "/nix/store/y0yamwmyk2p8h37hd9hfg3khnvjfhkln-python3.12-fastcov-1.16/bin/.fastcov-wrapped", line 1046, in main
    fastcov_json = getGcovCoverage(args)
                   ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y0yamwmyk2p8h37hd9hfg3khnvjfhkln-python3.12-fastcov-1.16/bin/.fastcov-wrapped", line 892, in getGcovCoverage
    fastcov_json = processGcdas(args, coverage_files, gcov_filter_options)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/y0yamwmyk2p8h37hd9hfg3khnvjfhkln-python3.12-fastcov-1.16/bin/.fastcov-wrapped", line 369, in processGcdas
    base_fastcov = fastcov_jsons.pop()
                   ^^^^^^^^^^^^^^^^^^^
IndexError: pop from empty list
```
