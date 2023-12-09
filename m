From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnome-resources: init at 1.2.1
Date: Sat, 09 Dec 2023 08:02:20 +0000
Message-ID: <272993.rc1421355535@nixpkgs.nixlore.dev>
In-Reply-To: <272993.patch.99817acca6f9@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev> <272993.patch.99817acca6f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993#discussion_r1421355535
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "gnome-resources";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nokyan";
> +    repo = "resources";
> +    rev = "v${version}";
> +    hash = "sha256-faZ6MDOu/y4+DX9ObjPyVkxKwmLffMJZ93Adf/t8nxQ=";

```suggestion
    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
```
