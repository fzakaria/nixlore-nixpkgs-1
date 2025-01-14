From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 7.0.1 -> 8.0.0
Date: Tue, 14 Jan 2025 18:23:54 +0000
Message-ID: <372777.rc1915403698@nixpkgs.nixlore.dev>
In-Reply-To: <372777.patch.45e7f2e21264@nixpkgs.nixlore.dev>
References: <372777@nixpkgs.nixlore.dev> <372777.patch.45e7f2e21264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372777#discussion_r1915403698
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
> @@ -68,8 +68,6 @@ rustPlatform.buildRustPackage {
>  
>    doCheck = false;
>  
> -  passthru.webui = rqbit-webui;

was this intentionally removed?
