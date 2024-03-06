From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncthingtray: 1.4.13 -> 1.5.0
Date: Wed, 06 Mar 2024 01:44:30 +0000
Message-ID: <293550.rc1513705867@nixpkgs.nixlore.dev>
In-Reply-To: <293550.patch.825ff0dcd3d4@nixpkgs.nixlore.dev>
References: <293550@nixpkgs.nixlore.dev> <293550.patch.825ff0dcd3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293550#discussion_r1513705867
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -33,14 +33,14 @@ https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1310136382 */
> [...]
>    pname = "syncthingtray";
>  
>    src = fetchFromGitHub {
>      owner = "Martchus";
>      repo = "syncthingtray";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-RysX2IAzhGz/L65nDEL2UQLXIjdkQRmMs7bqNQIR+eA=";
> +    sha256 = "sha256-O8FLjse2gY8KNWGXpUeZ83cNk0ZuRAZJJ3Am33/ABVw=";

```suggestion
    hash = "sha256-O8FLjse2gY8KNWGXpUeZ83cNk0ZuRAZJJ3Am33/ABVw=";
```
