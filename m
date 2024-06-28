From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sops: 3.8.1 -> 3.9.0
Date: Fri, 28 Jun 2024 16:26:34 +0000
Message-ID: <323177.rc1658993445@nixpkgs.nixlore.dev>
In-Reply-To: <323177.patch.db1d3a8f2281@nixpkgs.nixlore.dev>
References: <323177@nixpkgs.nixlore.dev> <323177.patch.db1d3a8f2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323177#discussion_r1658993445
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -1,22 +1,24 @@
> [...]
>    subPackages = [ "cmd/sops" ];
>  
>    ldflags = [ "-s" "-w" "-X github.com/getsops/sops/v3/version.Version=${version}" ];
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {
>      homepage = "https://github.com/getsops/sops";

Would you mind updating the homepage?
```suggestion
    homepage = "https://getsops.io/";
```
