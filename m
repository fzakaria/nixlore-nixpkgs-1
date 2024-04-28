From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ssg: init at 0.0.8
Date: Sun, 28 Apr 2024 10:08:00 +0000
Message-ID: <294847.rc1582076733@nixpkgs.nixlore.dev>
In-Reply-To: <294847.rc1582071315@nixpkgs.nixlore.dev>
References: <294847@nixpkgs.nixlore.dev> <294847.rc1582071315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294847#discussion_r1582076733
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41686,6 +41686,8 @@ with pkgs;
>  
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
> +  ssg = with python3Packages; toPythonApplication ssg;

> The name `ssg` is short and may cause conflicts in the future. Would you still add the attribute at the top level? Of course, if it is necessary, we should add it.

It's not really necessary, I'll remove it from the top level
