From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8125: 9.014.01 -> 9.015.00
Date: Sat, 15 Mar 2025 09:29:10 +0000
Message-ID: <385800.rc1996693488@nixpkgs.nixlore.dev>
In-Reply-To: <385800.patch.38da6b82f829@nixpkgs.nixlore.dev>
References: <385800@nixpkgs.nixlore.dev> <385800.patch.38da6b82f829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385800#discussion_r1996693488
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -1,24 +1,20 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "debian";
>      repo = "r8125";
> -    rev = version;
> -    sha256 = "sha256-vYgAOmKFQZDKrZsS3ynXB0DrT3wU0JWzNTYO6FyMG9M=";
> +    rev = "upstream/${version}";

```suggestion
    tag = "upstream/${version}";
```
