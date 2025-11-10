From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Mon, 10 Nov 2025 10:04:01 +0000
Message-ID: <332358.c3510587755@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-3510587755
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an evaluation error on `staging-next`:

```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "apple-sdk_13" at /nix/store/0w1ia83mgkcqdzaj1g864xiqzflghmi9-source/pkgs/by-name/vc/vcv-rack/package.nix:3, did you mean "apple-sdk_14", "apple-sdk_15" or "apple-sdk_26"?'
```

Can anyone confirm somehow this issue won't exist once `master` is merged into `staging-next`?
