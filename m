From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dtfabric: init at 20230520
Date: Sun, 27 Apr 2025 03:02:52 +0000
Message-ID: <388306.rc2061973555@nixpkgs.nixlore.dev>
In-Reply-To: <388306.patch.84b4273cc88f@nixpkgs.nixlore.dev>
References: <388306@nixpkgs.nixlore.dev> <388306.patch.84b4273cc88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388306#discussion_r2061973555
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtfabric/default.nix b/pkgs/development/python-modules/dtfabric/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  disabled = pythonOlder "3.8";
> +
> +  pythonImportsCheck = [ "dtfabric" ];
> +
> +  meta = {
> +    changelog = "https://github.com/libyal/dtfabric/releases/tag/${version}";
> +    description = "dtFabric, or data type fabric, is a project to manage data types and structures, as used in the libyal projects";

```suggestion
    description = "Project to manage data types and structures, as used in the libyal projects";
```
Please remove the package name.
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
