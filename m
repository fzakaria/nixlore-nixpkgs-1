From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.3.8 -> 0.4.1
Date: Sat, 06 Jan 2024 14:42:28 +0000
Message-ID: <278557.rc1443779650@nixpkgs.nixlore.dev>
In-Reply-To: <278557.rc1443772806@nixpkgs.nixlore.dev>
References: <278557@nixpkgs.nixlore.dev> <278557.rc1443772806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278557#discussion_r1443779650
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname = "appflowy";
> -  version = "0.3.8";
> +  version = "0.4.1";
>  
>    src = fetchzip {
> -    url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy-${version}-linux-x86_64.tar.gz";
> -    hash = "sha256-3ICeKSqzx1zp/KpaAFl9qLSaugWm4HZrKjrDCWz9ok4=";
> +    url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy-x86_64-unknown-linux-gnu-x86_64.tar.gz";

Thanks to point that out, I had a bad feeling when updating the link. I should have waited a bit more, since they're kinda used to uploading, then renaming their assets. 
Never mind, I fixed that in #279173
