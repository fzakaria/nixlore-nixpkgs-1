From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: 0.17.1 -> 0.17.6
Date: Fri, 25 Oct 2024 13:16:09 +0000
Message-ID: <349290.rc1816667108@nixpkgs.nixlore.dev>
In-Reply-To: <349290.patch.cf76bfffda84@nixpkgs.nixlore.dev>
References: <349290@nixpkgs.nixlore.dev> <349290.patch.cf76bfffda84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349290#discussion_r1816667108
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mutagen/default.nix b/pkgs/tools/misc/mutagen/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-M7h8qlqqGK4Nl4yXL7ZhGTq/CL+LdDpI/nv90koyu3Y=";
> +    hash = "sha256-GkTMc+gS90M0Jx00nV8+QW/F2iBMmi/oNpwFun18yy4=";
>    };
>  
> -  vendorHash = "sha256-kfzT+230KY2TJVc0qKMi4TysmltZSgF/OvL5nPLPcbM=";
> +  vendorHash = "sha256-Bd2fI2p/8JNoN3Q3sJFuF83YyXUi5j68udW6QnVMViM=";

```suggestion
  vendorHash = "sha256-J92LzjIsLlBOhnkWrp8MRgoe+4NzXyBgqQRigse5GQk=";
```
