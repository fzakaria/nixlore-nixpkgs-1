From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: fix Darwin build
Date: Mon, 01 Jan 2024 19:46:35 +0000
Message-ID: <276944.rc1439076702@nixpkgs.nixlore.dev>
In-Reply-To: <276944.patch.83cc44ebd923@nixpkgs.nixlore.dev>
References: <276944@nixpkgs.nixlore.dev> <276944.patch.83cc44ebd923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276944#discussion_r1439076702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ii/iir1/package.nix b/pkgs/by-name/ii/iir1/package.nix
> @@ -4,25 +4,26 @@
> [...]
> +    rev = finalAttrs.version;
>      hash = "sha256-T8gl51IkZIGq+6D5ge4Kb3wm5aw7Rhphmnf6TTGwHbs=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>  
>    meta = {
> +    homepage = "http://berndporr.github.io/iir1/";

```suggestion
    homepage = "https://berndporr.github.io/iir1/";
```
