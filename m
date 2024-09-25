From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetui: init at 1.5.3
Date: Wed, 25 Sep 2024 22:38:13 +0000
Message-ID: <342818.c2375390624@nixpkgs.nixlore.dev>
In-Reply-To: <342818@nixpkgs.nixlore.dev>
References: <342818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342818#issuecomment-2375390624
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i get same build error as ofborg

```
[1/2/4 built, 6 copied (1.1/1.1 MiB), 0.4 MiB DL] building kubetui-1.5.3 (checkPhase): test features::network::kube::description::related_resources::network_policy::tests::related_resources::エラーがでたときerrをerror: builder for '/nix/store/nv00mdr1z558q348vjn1jgbncwadsmdl-kubetui-1.5.3.drv' failed with exit code 101;
       last 10 log lines:
       > thread 'workers::kube::store::tests::kubeconfigからstateを生成' panicked at /build/kubetui-1.5.3-vendor.tar.gz/hyper-rustls/src/config.rs:55:62:
       > could not load platform certs: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       >
       >
       > failures:
       >     workers::kube::store::tests::kubeconfigからstateを生成
       >
       > test result: FAILED. 377 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.01s
       >
       > error: test failed, to rerun pass `--bin kubetui`
       For full logs, run 'nix log /nix/store/nv00mdr1z558q348vjn1jgbncwadsmdl-kubetui-1.5.3.drv'.
error: 1 dependencies of derivation '/nix/store/id1gwjgd8l48z8ckmlmlqdapa4lw93si-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/342818

1 package failed to build:
kubetui
```
