From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inshellisense: init at 0.0.1-rc.4
Date: Sat, 18 Nov 2023 00:43:02 +0000
Message-ID: <265958.rc1398015434@nixpkgs.nixlore.dev>
In-Reply-To: <265958@nixpkgs.nixlore.dev>
References: <265958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265958#discussion_r1398015434
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1884,6 +1884,8 @@ with pkgs;
>  
>    immich-cli = callPackage ../tools/misc/immich-cli { };
>  
> +  inshellisense = callPackage ../tools/misc/inshellisense { };

Shall be moved to `pkgs/by-name`, otherwise LGTM.
