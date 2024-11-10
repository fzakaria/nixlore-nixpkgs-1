From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: `2.2.0` -> `3.0.2`
Date: Sun, 10 Nov 2024 19:45:22 +0000
Message-ID: <354955.rc1835768236@nixpkgs.nixlore.dev>
In-Reply-To: <354955.patch.4841b84ef369@nixpkgs.nixlore.dev>
References: <354955@nixpkgs.nixlore.dev> <354955.patch.4841b84ef369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354955#discussion_r1835768236
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -64,8 +73,8 @@ python3.pkgs.buildPythonApplication rec {
>  
>    meta = with lib; {
>      description = "TUI todo manager";
> -    homepage = "https://github.com/kraanzu/dooit";
> -    changelog = "https://github.com/kraanzu/dooit/blob/v${version}/CHANGELOG.md";
> +    homepage = "https://github.com/${username}/${pname}";
> +    changelog = "https://github.com/${username}/${pname}/blob/v${ver}/CHANGELOG.md";

Would like to undo these. There's a lot of discussions around why it might be more DRY but is troublesome in nixpkgs.
