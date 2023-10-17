From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal install cd.iso can't be built with `nixpkgs.config.contentAddressedByDefault = true;`
Date: Tue, 17 Oct 2023 18:06:08 +0000
Message-ID: <261512.c1766911849@nixpkgs.nixlore.dev>
In-Reply-To: <261512@nixpkgs.nixlore.dev>
References: <261512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261512#issuecomment-1766911849
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #261571

Gets past eval but seems to fail to actually use those paths:
```
error: builder for '/nix/store/vcgqn8fdnzzwysai4lfsm8ndlb1w1qdq-closure-info.drv' failed with exit code 5;
       last 2 log lines:
       > structuredAttrs is enabled
       > jq: error (at <stdin>:0): Cannot iterate over null (null)
       For full logs, run 'nix log /nix/store/vcgqn8fdnzzwysai4lfsm8ndlb1w1qdq-closure-info.drv'.
```
