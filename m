From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.41.0 -> 0.54.0
Date: Wed, 07 May 2025 23:19:50 +0000
Message-ID: <405077.rc2078647107@nixpkgs.nixlore.dev>
In-Reply-To: <405077.patch.47adab9257ae@nixpkgs.nixlore.dev>
References: <405077@nixpkgs.nixlore.dev> <405077.patch.47adab9257ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405077#discussion_r2078647107
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -53,7 +53,7 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
>      mainProgram = "zarf";
> -    homepage = "https://github.com/defenseunicorns/zarf.git";
> +    homepage = "https://github.com/zarf-dev/zarf.git";

```suggestion
    homepage = "https://zarf.dev";
```
Looks like upstream has a proper homepage.
