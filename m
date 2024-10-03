From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:38:20 +0000
Message-ID: <346043.rc1786148505@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786148505
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/plists.nix b/pkgs/by-name/ap/apple-sdk/common/plists.nix
> @@ -0,0 +1,307 @@
> [...]
> +  # is removed because NixPkgs only supports darwin-x86_64 and darwin-arm64.
> +  Architectures = [
> +    {
> +      Identifier = "Standard";
> +      Type = "Architecture";
> +      Name = "Standard Architectures (Apple Silicon, 64-bit Intel)";
> +      RealArchitectures = [
> +        "arm64"

I guess this is incorrect for 10.12? But that’s okay, since it’s going away soon anyway. (Or was this already present under the guise of iOS support?)
