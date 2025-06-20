From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.rocmcxx: rm bootstrap compiler references
Date: Fri, 20 Jun 2025 17:16:56 +0000
Message-ID: <418461.r2946868619@nixpkgs.nixlore.dev>
In-Reply-To: <418461@nixpkgs.nixlore.dev>
References: <418461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418461#pullrequestreview-2946868619
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built clr, currently building hipblaslt, roc*, hipblas, rocm-path and ollama

```
  /nix/store/j5qjs1dn7d20k39a9n0fiqp8rmhk371v-hipblaslt-6.3.3.drv
  /nix/store/afv0ph3ycdqicc39n7vj47pwbsrql6z4-rocblas-6.3.3.drv
  /nix/store/x749mkj3l9l5499nxcxn66xxzg7j9wbh-rocprim-6.3.3.drv
  /nix/store/j8vcw0vi9r7xcspnqqrv0bikwb7asp7s-rocsparse-6.3.3.drv
  /nix/store/w0hsfcgcnh7vxhgd1wv81w02xkbfdc7h-rocsolver-6.3.3.drv
  /nix/store/4cdsizq0flzlgpmls7l91mr9qg8b1xqa-hipblas-6.3.3.drv
  /nix/store/924vc0rkkyx4mbbmbxs1bc25mxj1wd1n-rocm-path.drv
  /nix/store/bznv2dflgrqn1lfcxv4dg3l2bl7rqibm-ollama-0.9.1.drv
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
