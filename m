From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Fri, 08 Nov 2024 12:38:12 +0000
Message-ID: <348979.rc1834341354@nixpkgs.nixlore.dev>
In-Reply-To: <348979.rc1826576802@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev> <348979.rc1826576802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#discussion_r1834341354
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unyaffs/package.nix b/pkgs/by-name/un/unyaffs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  versionCheckProgramArg = "-V";
> +
> +  meta = {
> +    description = "Tool to extract files from a YAFFS2 file system image";
> +    homepage = "https://github.com/whataday/unyaffs";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ KSJ2000 ];

I'm not sure why the ofborg-eval is failing.
I thought it was because of the extra "" I added for githubID that others didn't, but it was not the case. Ofborg failure was the same afterwards, so I don't know what I'm supposed to do.
