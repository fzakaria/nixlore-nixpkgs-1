From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-go: 1.33.0 -> 1.34.1
Date: Tue, 07 May 2024 18:56:14 +0000
Message-ID: <308014.rc1592931603@nixpkgs.nixlore.dev>
In-Reply-To: <308014.patch.b6628ad38970@nixpkgs.nixlore.dev>
References: <308014@nixpkgs.nixlore.dev> <308014.patch.b6628ad38970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308014#discussion_r1592931603
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-go/default.nix b/pkgs/development/tools/protoc-gen-go/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.34.1";
>  
>    src = fetchFromGitHub {
>      owner = "protocolbuffers";
>      repo = "protobuf-go";
>      rev = "v${version}";
> -    sha256 = "sha256-hA/UweNQSVzMeauIol73p9yYYCvnLcZNTYMrRWk9dBg=";
> +    sha256 = "sha256-xbfqN/t6q5dFpg1CkxwxAQkUs8obfckMDqytYzuDwF4=";

```suggestion
    hash = "sha256-xbfqN/t6q5dFpg1CkxwxAQkUs8obfckMDqytYzuDwF4=";
```
