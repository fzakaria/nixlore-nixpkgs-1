From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nodejs_18: 18.19.1 -> 18.20.0"
Date: Thu, 28 Mar 2024 19:18:23 +0000
Message-ID: <299809.rc1543514613@nixpkgs.nixlore.dev>
In-Reply-To: <299809.patch.49adc35edc6a@nixpkgs.nixlore.dev>
References: <299809@nixpkgs.nixlore.dev> <299809.patch.49adc35edc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299809#discussion_r1543514613
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -19,8 +19,8 @@ let
>  in
>  buildNodejs {
>    inherit enableNpm;
> -  version = "18.20.0";
> -  sha256 = "sha256-BMhneaLMfu/fzzeanYWIOqHTsdyJCbYiGxY2hIF4VqQ=";
> +  version = "18.19.1";

Would you mind leaving a comment about the `ffi-napi` breakage? 
Besides that, LGTM. Thanks!
