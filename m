From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-lfs-transfer: init at 0.1.0-unstable-2024-10-07
Date: Sun, 03 Nov 2024 03:31:54 +0000
Message-ID: <350130.rc1826895810@nixpkgs.nixlore.dev>
In-Reply-To: <350130.patch.539e4e2733a8@nixpkgs.nixlore.dev>
References: <350130@nixpkgs.nixlore.dev> <350130.patch.539e4e2733a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350130#discussion_r1826895810
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorHash = "sha256-1cGlhLdnU6yTqzcB3J1cq3gawncbtdgkb3LFh2ZmXbM=";
> +
> +  meta = {
> +    description = "Server-side implementation of the Git LFS pure-SSH protocol";
> +    mainProgram = "git-lfs-transfer";
> +    homepage = "https://github.com/charmbracelet/git-lfs-transfer";
> +    license = with lib.licenses; [ mit ];

```suggestion
    license = lib.licenses.mit;
```
