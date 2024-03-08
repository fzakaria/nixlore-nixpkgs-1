From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Fri, 08 Mar 2024 07:35:10 +0000
Message-ID: <267890.rc1517332675@nixpkgs.nixlore.dev>
In-Reply-To: <267890.patch.3d1f0b5af0a5@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev> <267890.patch.3d1f0b5af0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#discussion_r1517332675
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -32,22 +32,22 @@
> [...]
>  
>    # macOS - Unlocker
>    unlockerSrc = fetchFromGitHub {
>      owner = "paolo-projects";
>      repo = "unlocker";
>      rev = "${unlockerVersion}";
> -    sha256 = "sha256-kpvrRiiygfjQni8z+ju9mPBVqy2gs08Wj4cHxE9eorQ=";
> +    sha256 = "sha256-JSEW1gqQuLGRkathlwZU/TnG6dL/xWKW4//SfE+kO0A=";

```suggestion
    hash = "sha256-JSEW1gqQuLGRkathlwZU/TnG6dL/xWKW4//SfE+kO0A=";
```
