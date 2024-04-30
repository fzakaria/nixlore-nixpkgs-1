From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-go: 1.33.0 -> 1.34.1
Date: Tue, 30 Apr 2024 16:19:36 +0000
Message-ID: <308014.rc1585155197@nixpkgs.nixlore.dev>
In-Reply-To: <308014.patch.b6628ad38970@nixpkgs.nixlore.dev>
References: <308014@nixpkgs.nixlore.dev> <308014.patch.b6628ad38970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308014#discussion_r1585155197
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-go/default.nix b/pkgs/development/tools/protoc-gen-go/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.34.0";
>  
>    src = fetchFromGitHub {
>      owner = "protocolbuffers";
>      repo = "protobuf-go";
>      rev = "v${version}";
> -    sha256 = "sha256-hA/UweNQSVzMeauIol73p9yYYCvnLcZNTYMrRWk9dBg=";
> +    sha256 = "sha256-4ohTWJW82oTi+A5oYuVTABjw2bPWe/CpEF/WMaOuZg0=";

```suggestion
    hash = "sha256-4ohTWJW82oTi+A5oYuVTABjw2bPWe/CpEF/WMaOuZg0=";
```
