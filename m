From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Generate and refine documentation for `lib.customisation`
Date: Fri, 20 Oct 2023 17:46:04 +0000
Message-ID: <262301.rc1367328815@nixpkgs.nixlore.dev>
In-Reply-To: <262301.patch.0695d3e8fe08@nixpkgs.nixlore.dev>
References: <262301@nixpkgs.nixlore.dev> <262301.patch.0695d3e8fe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262301#discussion_r1367328815
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -55,6 +59,11 @@ rec {
>       injects `override` attribute which can be used to override arguments of
>       the function.
> 
> +     Please refer to "Nixpkgs Contributors Guide" section
> +     "<pkg>.overrideDerivation" to learn about `overrideDerivation` and caveats

```suggestion
     Please refer to  documentation on [`<pkg>.overrideDerivation`](#sec-pkg-overrideDerivation) to learn about `overrideDerivation` and caveats
```
This should render cleanly in the HTML manual.
