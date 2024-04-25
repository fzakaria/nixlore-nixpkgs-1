From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: unstable-2024-01-17 -> 0-unstable-2024-04-22
Date: Thu, 25 Apr 2024 08:36:36 +0000
Message-ID: <306562.c2076663121@nixpkgs.nixlore.dev>
In-Reply-To: <306562@nixpkgs.nixlore.dev>
References: <306562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306562#issuecomment-2076663121
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `cargoHash` needs to be updated
> * fixes darwin eval
> 
> ```
> buildInputs = [
>   openssl
> ] ++ lib.optionals stdenv.isLinux [
>   gnome.gnome-keyring
> ] ++ lib.optionals stdenv.isDarwin [
>   darwin.apple_sdk.frameworks.Security
>   darwin.apple_sdk.frameworks.SystemConfiguration
> ];
> ```

@emilytrau I applied the fixes. Thanks
