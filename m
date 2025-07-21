From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 21 Jul 2025 13:21:46 +0000
Message-ID: <424162.c3096774101@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3096774101
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval suddenly fails because of these warnings:

```
        > evaluation warning: haskellPackages.llvm-ffi: LLVM 21 is available in Nixpkgs, consider updating.
       > evaluation warning: haskellPackages.llvm-ffi: LLVM 21 is available in Nixpkgs, consider updating.
```

But.. that doesn't make sense. `llvmPackages_21` doesn't exist. :confused: 

Edit: Interestingly, only the `pull_request_target` Eval failed. The run on the `push` event didn't...
