From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 2.5.1 -> 3.0.0
Date: Thu, 27 Jun 2024 08:50:36 +0000
Message-ID: <321380.rc1656732523@nixpkgs.nixlore.dev>
In-Reply-To: <321380.r2144698112@nixpkgs.nixlore.dev>
References: <321380@nixpkgs.nixlore.dev> <321380.r2144698112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321380#discussion_r1656732523
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon-spin/default.nix b/pkgs/development/tools/fermyon-spin/default.nix
> @@ -19,15 +19,15 @@ let
>    # TODO: It'd be nice to write an update script that would update all of these
>    # hashes together.
>    packageHash = {
> -    x86_64-linux = "sha256-gYHIfvgofT9tKYCchZoRYvioLCtp2wfaOtuVWxTyujM=";
> +    x86_64-linux = "sha256-rr/DfKeZAwuxJXav8f4vJ7p/56z4utY00CYCKG88xYI=";
>      aarch64-linux = "sha256-zW+aeUc67pa6mQQkfazShHKAvGeucswLK1eRCxzXOJM=";
>      x86_64-darwin = "sha256-ph+SrrxOIyG9rRS098duhvDFiNGuh0o2uemm++J+zKw=";
>      aarch64-darwin = "sha256-eOpRaivRhk841/TCxC4ygw27UrPkqQCMH2mme2qo8V8=";

This will likely break because these hashes are not updated.
