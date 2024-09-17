From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-icon-theme: unstable-2021-07-21 -> unstable-2024-05-26
Date: Tue, 17 Sep 2024 02:11:24 +0000
Message-ID: <335599.rc1762180854@nixpkgs.nixlore.dev>
In-Reply-To: <335599.patch.6399a3075b05@nixpkgs.nixlore.dev>
References: <335599@nixpkgs.nixlore.dev> <335599.patch.6399a3075b05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335599#discussion_r1762180854
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/dracula-icon-theme/default.nix b/pkgs/data/icons/dracula-icon-theme/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "dracula-icon-theme";
> -  version = "unstable-2021-07-21";
> +  version = "unstable-2024-05-26";

```suggestion
  version = "0-unstable-2024-05-26";
```
