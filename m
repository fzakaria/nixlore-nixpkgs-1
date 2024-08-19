From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Mon, 19 Aug 2024 21:34:47 +0000
Message-ID: <335110.c2297497746@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2297497746
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here’s the non‐Python ones:
> 
> ```
> trace: Package sudo-1.9.15p5 in /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/tools/security/sudo/default.nix:77 The variable "configureFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set, continuing anyway.
> trace: Warning while evaluating appindicator-sharp-5a79cde93da6d68a4b1373f1ce5796c3c5fe1b37: «unstructured-arrays»: The variable "installFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating bonmin-1.8.9: «unstructured-arrays»: The variable "configureFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating cargo-cache-0.8.3: «unstructured-arrays»: The variable "checkFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating fac-build-0.5.4: «unstructured-arrays»: The variable "checkFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating intermodal-0.1.13: «unstructured-arrays»: The variable "checkFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating janus-gateway-1.2.3: «unstructured-arrays»: The variable "makeFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating keytar-7.9.0: «unstructured-arrays»: The variable "npmFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating monolith-2.8.1: «unstructured-arrays»: The variable "checkFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating oculante-0.8.22: «unstructured-arrays»: The variable "checkFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating php-apcu-5.1.23: «unstructured-arrays»: The variable "checkFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating sacd-19.7.16.37: «unstructured-arrays»: The variable "makeFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating scalapack-2.2.1: «unstructured-arrays»: The variable "checkFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating sudo-1.9.15p5: «unstructured-arrays»: The variable "configureFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating uvccapture-0.5: «unstructured-arrays»: The variable "makeFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating warmux-unstable-2017-10-20: «unstructured-arrays»: The variable "configureFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating webkit2-sharp-a59fd76dd730432c76b12ee6347ea66567107ab9: «unstructured-arrays»: The variable "installFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating xmoji: «unstructured-arrays»: The variable "makeFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> trace: Warning while evaluating xr-hardware-1.1.1: «unstructured-arrays»: The variable "installFlagsArray" will be misinterpreted as single element bash array because __structuredAttrs is not set
> ```

All of them removed in #335925.
