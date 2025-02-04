From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweethome3d: add darwin support
Date: Tue, 04 Feb 2025 12:57:09 +0000
Message-ID: <375760.rc1941116565@nixpkgs.nixlore.dev>
In-Reply-To: <375760.patch.2104422985fa@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev> <375760.patch.2104422985fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760#discussion_r1941116565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -1,132 +1,55 @@
> [...]
> -in {
>  
> -  application = mkSweetHome3D rec {
> -    pname = lib.toLower module + "-application";
> -    version = "7.5";
> -    module = "SweetHome3D";
> +  meta = {
> +    homepage = "http://www.sweethome3d.com/index.jsp";

```suggestion
    homepage = "https://www.sweethome3d.com/index.jsp";
```
