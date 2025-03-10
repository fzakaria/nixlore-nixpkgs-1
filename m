From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdk4: unstable-2021-04-27 -> unstable-2024-08-16, unbreak
Date: Mon, 10 Mar 2025 10:16:18 +0000
Message-ID: <388460.rc1986993573@nixpkgs.nixlore.dev>
In-Reply-To: <388460.patch.2dfa8c9adeaa@nixpkgs.nixlore.dev>
References: <388460@nixpkgs.nixlore.dev> <388460.patch.2dfa8c9adeaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388460#discussion_r1986993573
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdk4/package.nix b/pkgs/by-name/md/mdk4/package.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "mdk4";
> -  version = "unstable-2021-04-27";
> +  version = "unstable-2024-08-16";

```suggestion
  version = "0-unstable-2024-08-16";
```
version must start with a digit (new policy)
