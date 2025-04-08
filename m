From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: init at 0.2.1
Date: Tue, 08 Apr 2025 15:33:16 +0000
Message-ID: <396518.rc2033468233@nixpkgs.nixlore.dev>
In-Reply-To: <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
References: <396518@nixpkgs.nixlore.dev> <396518.patch.6655ee4f8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396518#discussion_r2033468233
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An experimental open source slicer for masked stereolithography (resin) printers.";
> +    homepage = "https://connorcode.com/projects/mslicer";

```suggestion
    homepage = "https://connorcode.com/projects/mslicer";
    changelog = "https://github.com/connorslade/mslicer/releases/tag/${finalAttrs.version}";
```
