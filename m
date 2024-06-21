From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: 1.9.0-Jumbo-1 -> rolling-2404
Date: Fri, 21 Jun 2024 20:48:28 +0000
Message-ID: <318620.rc1649417088@nixpkgs.nixlore.dev>
In-Reply-To: <318620.patch.60d1d87d756f@nixpkgs.nixlore.dev>
References: <318620@nixpkgs.nixlore.dev> <318620.patch.60d1d87d756f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318620#discussion_r1649417088
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -1,32 +1,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "openwall";
>      repo = pname;
> -    rev = "1.9.0-Jumbo-1";
> -    sha256 = "sha256-O1iPh5QTMjZ78sKvGbvSpaHFbBuVc1z49UKTbMa24Rs=";
> +    rev = "f9fedd238b0b1d69181c1fef033b85c787e96e57";
> +    sha256 = "sha256-zvoN+8Sx6qpVg2JeRLOIH1ehfl3tFTv7r5wQZ44Qsbc=";

`hash` is preferred

```suggestion
    hash = "sha256-zvoN+8Sx6qpVg2JeRLOIH1ehfl3tFTv7r5wQZ44Qsbc=";
```
