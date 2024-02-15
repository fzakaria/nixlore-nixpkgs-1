From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Thu, 15 Feb 2024 13:55:15 +0000
Message-ID: <286134.rc1491046288@nixpkgs.nixlore.dev>
In-Reply-To: <286134.patch.af3f6302b04f@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev> <286134.patch.af3f6302b04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#discussion_r1491046288
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -351,17 +350,17 @@ Examples:
>  
>  # v$channel_version ($support_phase)
>  {
> -  aspnetcore_$major_minor_underscore = buildAspNetCore {
> +  aspnetcorer = buildAspNetCore {

```suggestion
  aspnetcore = buildAspNetCore {
```
