From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:22:35 +0000
Message-ID: <346043.rc1786858597@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786148505@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786148505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786858597
X-GitHub-Login: reckenrode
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

See above. It’s whatever came from xcbuild. I don’t think I changed anything except at the end.
