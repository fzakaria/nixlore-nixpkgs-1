From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unyaffs: init at 0.9
Date: Sat, 02 Nov 2024 14:13:05 +0000
Message-ID: <348979.rc1826576802@nixpkgs.nixlore.dev>
In-Reply-To: <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
References: <348979@nixpkgs.nixlore.dev> <348979.patch.8f728739cf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348979#discussion_r1826576802
X-GitHub-Login: Aleksanaa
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

Oh you haven't added yourself to maintainer-list yet?

See https://github.com/NixOS/nixpkgs/tree/master/maintainers

```
       error: undefined variable 'KSJ2000'
       at /home/aleksana/.cache/nixpkgs-review/pr-348979/nixpkgs/pkgs/by-name/un/unyaffs/package.nix:42:43:
           41|     platforms = lib.platforms.unix;
           42|     maintainers = with lib.maintainers; [ KSJ2000 ];
```
Please add another commit: `maintainers: add KSJ2000` and put it below this commit. See https://stackoverflow.com/questions/2740537/reordering-of-commits
