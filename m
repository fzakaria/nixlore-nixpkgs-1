From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pihole: 6.1 -> 6.1.4
Date: Mon, 08 Sep 2025 14:33:05 +0000
Message-ID: <414796.rc2330446293@nixpkgs.nixlore.dev>
In-Reply-To: <414796.patch.82a3e70b2db5@nixpkgs.nixlore.dev>
References: <414796@nixpkgs.nixlore.dev> <414796.patch.82a3e70b2db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414796#discussion_r2330446293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1194,6 +1194,7 @@ in
>    pict-rs = runTest ./pict-rs.nix;
>    pingvin-share = runTest ./pingvin-share.nix;
>    pinnwand = runTest ./pinnwand.nix;
> +  pihole-ftl = import ./pihole-ftl { inherit runTest; };

```suggestion
  pihole-ftl = runTest ./pihole-ftl/basic.nix;
```
