From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pico-sdk: 2.0.0 -> 2.1.0
Date: Tue, 21 Jan 2025 16:19:39 +0000
Message-ID: <364401.rc1924019802@nixpkgs.nixlore.dev>
In-Reply-To: <364401.patch.ca228f3532a6@nixpkgs.nixlore.dev>
References: <364401@nixpkgs.nixlore.dev> <364401.patch.ca228f3532a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364401#discussion_r1924019802
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pico-sdk/package.nix b/pkgs/by-name/pi/pico-sdk/package.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>        if (withSubmodules) then
>          "sha256-fVSpBVmjeP5pwkSPhhSCfBaEr/FEtA82mQOe/cHFh0A="

```suggestion
        "sha256-nLn6H/P79Jbk3/TIowH2WqmHFCXKEy7lgs7ZqhqJwDM="
```
