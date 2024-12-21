From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.11.18.00 -> 2024.12.09.00
Date: Sat, 21 Dec 2024 15:56:10 +0000
Message-ID: <362234.c2558158638@nixpkgs.nixlore.dev>
In-Reply-To: <362234@nixpkgs.nixlore.dev>
References: <362234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362234#issuecomment-2558158638
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar: all these exact derivations did succeed on Hydra, so your premise seems to be wrong (at least partially).

Hmm I wonder how come I observed those issues back then, but never mind - indeed after a `git pull` on `staging-next`, I see that the following are already available on Hydra:

```
  /nix/store/534n7wivq8sdz5ic4w4gdraw0kpsvymi-edencommon-2024.11.18.00
  /nix/store/mabgbz26viby4cc56jwlilq0kirp5bmb-fb303-2024.11.18.00
  /nix/store/zjkylz8wi17smirbwrm45n1fwg1pdm4r-fbthrift-2024.11.18.00
  /nix/store/2534q819rdjsa0bnanzvicgg7yxw0b7k-fbthrift-2024.11.18.00-lib
  /nix/store/6alr46yyjqhsk9mzs9cd7i6r2w4nwy9p-wangle-2024.11.18.00
  /nix/store/d46fvdghpiwm1kiqwr3p1vy492qr72cc-watchman-2024.11.18.00
```

Not exactly the ones I listed above (hashes are different), but the development environment I wanted to test that builds for me on `staging-next` builds now.

I'll leave to you the decision of whether to target this to `staging` or `staging-next`.
