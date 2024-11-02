From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-lfs-transfer: init at 0.1.0-unstable-2024-10-07
Date: Sat, 02 Nov 2024 21:52:48 +0000
Message-ID: <350130.rc1826860307@nixpkgs.nixlore.dev>
In-Reply-To: <350130.patch.539e4e2733a8@nixpkgs.nixlore.dev>
References: <350130@nixpkgs.nixlore.dev> <350130.patch.539e4e2733a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350130#discussion_r1826860307
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "422d24414fe4b803849b3f6fe7c4d8ab1b40803b";
> +    hash = "sha256-YsplPW3i4W1RfkWQI1eGXFXb3JofQwKe+9LbjxeL1cM=";
> +  };
> +
> +  vendorHash = "sha256-1cGlhLdnU6yTqzcB3J1cq3gawncbtdgkb3LFh2ZmXbM=";
> +
> +  meta = {
> +    description = "Server-side implementation of the Git LFS pure-SSH protocol.";

```suggestion
    description = "Server-side implementation of the Git LFS pure-SSH protocol";
```
