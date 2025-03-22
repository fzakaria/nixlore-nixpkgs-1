From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Sat, 22 Mar 2025 22:31:38 +0000
Message-ID: <388272.rc2008959424@nixpkgs.nixlore.dev>
In-Reply-To: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev> <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#discussion_r2008959424
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -53,8 +82,11 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
>      mainProgram = "zarf";
> -    homepage = "https://github.com/defenseunicorns/zarf.git";
> +    homepage = "https://github.com/zarf-dev/zarf.git";

```suggestion
    homepage = "https://zarf.dev/";
```
We prefer the landing page here, when possible.
