From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Thu, 25 Jan 2024 18:39:55 +0000
Message-ID: <282184.c1910777732@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910777732
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `nix derivation show` for https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fp52nf36wdkhflbb61p85n051rnk3cmzm-bazel-build-jaxlib-0.4.23.drv?via-job=3ef9a959-e327-4013-94d3-33ba5fb600f7 I see no mention of `--config=cuda` (https://github.com/google/jax/blob/a6f26306b387ce082358e8e94fdcfd777773475f/build/build.py#L294-L295)

Is it intentional we add `--config=cuda` to `fetchAttrs.bazelFlags` but not to the following? https://github.com/NixOS/nixpkgs/blob/2047e2ce33c6c14921df01a3d71e9faee80e2017/pkgs/development/python-modules/jaxlib/default.nix#L215

(again, I've no idea what I'm talking about)
