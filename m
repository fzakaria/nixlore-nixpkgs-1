From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssg: init at 0-unstable-2024-11-23
Date: Fri, 10 Jan 2025 15:59:36 +0000
Message-ID: <358312.rc1910579124@nixpkgs.nixlore.dev>
In-Reply-To: <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
References: <358312@nixpkgs.nixlore.dev> <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358312#discussion_r1910579124
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-NxfZbwKo8SY0XfWivQ42cNqIbJQ1EBsxPFr70ZU9G6E=";
> +
> +  ldFlags = [
> +    "-s"
> +    "-w"
> +  ];
> +

```suggestion
passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
For unstable update script.
