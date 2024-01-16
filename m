From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 04:07:36 +0000
Message-ID: <278750.rc1452906106@nixpkgs.nixlore.dev>
In-Reply-To: <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1452906106
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "scalpel";
> +  version = "2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "sleuthkit";
> +    repo = "scalpel";
> +    rev = "35e1367";

```suggestion
    rev = "35e1367ef2232c0f4883c92ec2839273c821dd39";
```
full hash required -- repo could go active and get millions of commits tmw, never know.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#sources
