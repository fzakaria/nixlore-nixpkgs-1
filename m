From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Thu, 03 Jul 2025 08:57:43 +0000
Message-ID: <382756.c3031455690@nixpkgs.nixlore.dev>
In-Reply-To: <382756@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#issuecomment-3031455690
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `npu-umd-test` and `npu-kmd-test` looked fine on my ThinkPad X13 Yoga Gen5 (CPU: Intel(R) Core(TM) Ultra 5 135U).

```
$ patchelf --print-rpath $(which npu-umd-test
/nix/store/g4h8yviv4r2rfnwzlmc746s5ls22zvgd-level-zero-1.22.4/lib:/nix/store/q4wq65gl3r8fy746v9bbwgx4gzn0r2kl-glibc-2.40-66/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
```
