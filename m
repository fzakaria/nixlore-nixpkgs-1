From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: Fix bug when supplying release src.
Date: Mon, 05 May 2025 17:25:31 +0000
Message-ID: <404391.c2851729897@nixpkgs.nixlore.dev>
In-Reply-To: <404391@nixpkgs.nixlore.dev>
References: <404391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404391#issuecomment-2851729897
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Apparently, it's not good format-wise. According to the CI error log, you should:

```
 Please format them by going to the Nixpkgs root directory and running one of:
  nix-shell --run treefmt
  nix develop --command treefmt
  nix fmt
```

We should also open a PR on the Coq/Rocq Nix Toolbox repo to test that this doesn't break anything (unlikely). See https://github.com/rocq-community/coq-nix-toolbox?tab=readme-ov-file#testing-rocqpackages-updates-in-nixpkgs if you want to do it yourself.
