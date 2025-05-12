From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.65.0 -> 1.69.0
Date: Mon, 12 May 2025 08:53:28 +0000
Message-ID: <406389.c2871588043@nixpkgs.nixlore.dev>
In-Reply-To: <406389@nixpkgs.nixlore.dev>
References: <406389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406389#issuecomment-2871588043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost there:
```
 Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for litellm-1.69.0-py3-none-any.whl
       >   - openai<1.76.0,>=1.68.2 not satisfied by version 1.78.0
       For full logs, run 'nix log /nix/store/m69n3ab778iaqh5jr7dkhxw3srcdpbcv-python3.12-litellm-1.69.0.drv'.
error:
```
