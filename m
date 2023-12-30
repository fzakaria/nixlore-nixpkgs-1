From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Sat, 30 Dec 2023 08:29:12 +0000
Message-ID: <277647.rc1438510537@nixpkgs.nixlore.dev>
In-Reply-To: <277647.patch.db0c2f5db4ba@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.patch.db0c2f5db4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1438510537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -34,38 +40,47 @@ let
> [...]
>    pname = "archivebox";
> -  version = "0.6.2";
> +  version = "0.7.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-zHty7lTra6yab9d0q3EqsPG3F+lrnZL6PjQAbL1A2NY=";
> +    sha256 = "sha256-IBKYp6AKQTC6LiCS2KLGFy51/U18R+eYhbRdhrq8/pw=";

```suggestion
    hash = "sha256-IBKYp6AKQTC6LiCS2KLGFy51/U18R+eYhbRdhrq8/pw=";
```
