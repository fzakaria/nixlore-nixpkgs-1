From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: `20231113.0` -> `20240311.0-unstable-2024-03-25`
Date: Tue, 20 Feb 2024 07:57:40 +0000
Message-ID: <290133.rc1495379190@nixpkgs.nixlore.dev>
In-Reply-To: <290133.patch.3580815ea850@nixpkgs.nixlore.dev>
References: <290133@nixpkgs.nixlore.dev> <290133.patch.3580815ea850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290133#discussion_r1495379190
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildGoModule {
>    pname = "gvisor";
> -  version = "20231113.0";
> +  version = "20240216.0";

Not sure I get this right but the commit says: `Merge release-20240212.0-16-gaa1a66353`,
so I would assume version should be `20240212.0` or `20240212.0-16`?
