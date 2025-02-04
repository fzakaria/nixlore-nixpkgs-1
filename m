From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] midis2jam2: init at 1.10.0
Date: Tue, 04 Feb 2025 14:10:28 +0000
Message-ID: <379138.c2634084006@nixpkgs.nixlore.dev>
In-Reply-To: <379138@nixpkgs.nixlore.dev>
References: <379138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379138#issuecomment-2634084006
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Running phase: configurePhase
       > /private/tmp/nix-build-midis2jam2-1.10.0.drv-0/tmp.X5IesYpBk3 /private/tmp/nix-build-midis2jam2-1.10.0.drv-0/source
       > Traceback (most recent call last):
       >   File "/nix/store/ra60y6hscah90rsy9fx04by43bnmc6ab-python3.12-ephemeral-port-reserve-1.1.4/bin/.ephemeral-port-reserve-wrapped", line 9, in <module>
       >     sys.exit(main())
       >              ^^^^^^
       >   File "/nix/store/ra60y6hscah90rsy9fx04by43bnmc6ab-python3.12-ephemeral-port-reserve-1.1.4/lib/python3.12/site-packages/ephemeral_port_reserve.py", line 56, in main
       >     port = reserve(*argv[1:])
       >            ^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ra60y6hscah90rsy9fx04by43bnmc6ab-python3.12-ephemeral-port-reserve-1.1.4/lib/python3.12/site-packages/ephemeral_port_reserve.py", line 33, in reserve
       >     s.bind((ip, port))
       > PermissionError: [Errno 1] Operation not permitted
       For full logs, run 'nix log /nix/store/f777clfbbqvr6s3q27bj7accpxwjs6j5-midis2jam2-1.10.0.drv'.
```
Looks like a test fails
