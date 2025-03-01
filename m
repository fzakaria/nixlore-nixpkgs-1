From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svox: 2018-02-14 -> 2021-05-06 + darwin fix
Date: Sat, 01 Mar 2025 15:01:01 +0000
Message-ID: <375450.rc1976434169@nixpkgs.nixlore.dev>
In-Reply-To: <375450.patch.39bb5cb5c89d@nixpkgs.nixlore.dev>
References: <375450@nixpkgs.nixlore.dev> <375450.patch.39bb5cb5c89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375450#discussion_r1976434169
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svox/package.nix b/pkgs/by-name/sv/svox/package.nix
> @@ -8,16 +8,20 @@
>  
>  stdenv.mkDerivation {
>    pname = "svox";
> -  version = "2018-02-14";
> +  version = "2021-05-06";

The current policy is to use `${lastVersion}-unstable-${commitDate}` for commits:

```suggestion
  version = "0-unstable-2021-05-06";
```
