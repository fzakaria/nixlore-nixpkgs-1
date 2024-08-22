From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Thu, 22 Aug 2024 13:46:13 +0000
Message-ID: <328873.rc1727093993@nixpkgs.nixlore.dev>
In-Reply-To: <328873.patch.f28182d44a7f@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev> <328873.patch.f28182d44a7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#discussion_r1727093993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkvmi/package.nix b/pkgs/by-name/li/libkvmi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    description = "KVM virtual machine introspection library";
> +    homepage = "https://github.com/bitdefender/libkvmi";
> +    license = lib.licenses.lgpl3;
> +    platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;

```suggestion
    platforms = [ "x86_64-linux" ];
```
