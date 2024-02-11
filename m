From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.14.3 -> 1.14.4
Date: Sun, 11 Feb 2024 10:19:36 +0000
Message-ID: <287895.rc1485565180@nixpkgs.nixlore.dev>
In-Reply-To: <287895.rc1485383830@nixpkgs.nixlore.dev>
References: <287895@nixpkgs.nixlore.dev> <287895.rc1485383830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287895#discussion_r1485565180
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pcloud/default.nix b/pkgs/applications/networking/pcloud/default.nix
> @@ -38,13 +38,13 @@
> [...]
> -  version = "1.14.3";
> -  code = "XZ7IM70ZtWFon9pgEbk4XuvzJsTduQUyGFwV";
> +  version = "1.14.4";
> +  code = "XZDh750ZBgJa45xqQ8H1ztdMFX2wVhOCTOFk";
>  
>    # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
>    src = fetchzip {
>      url = "https://api.pcloud.com/getpubzip?code=${code}&filename=${pname}-${version}.zip";

kk, applied
