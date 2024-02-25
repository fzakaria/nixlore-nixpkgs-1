From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] rPackages.pkgdepends: fix compile error
Date: Sun, 25 Feb 2024 12:50:18 +0000
Message-ID: <291230.c1962928994@nixpkgs.nixlore.dev>
In-Reply-To: <291230@nixpkgs.nixlore.dev>
References: <291230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291230#issuecomment-1962928994
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on linux-aarch64, looking good!
```
> pkgdepends::current_config()
# pkg config
## build_vignettes
<default>
[1] FALSE

## sysreqs_verbose
<default>
[1] FALSE

## sysreqs_db_update
<default>
[1] TRUE

## metadata_cache_dir
<default>
[1] "/run/user/1000/RtmpUU5QPy/file5e2db1a24ef"

## platforms
<default>
[1] "aarch64-unknown-linux-gnu-ubuntu-23.10"
[2] "source"                                

## goal
<default>
[1] "unknown"

## r_versions
<default>
[1] "4.3.2"

## cache_dir
<default>
[1] "/run/user/1000/RtmpUU5QPy/file5e2d32bb2ffa"

## library
<default>
NULL

## metadata_update_after
<default>
Time difference of 24 hours

## include_linkingto
<default>
[1] FALSE

## sysreqs_rspm_repo_id
<default>
[1] "1"

## sysreqs_update
<default>
[1] FALSE

## package_cache_dir
<default>
NULL

## sysreqs_rspm_url
<default>
[1] "https://packagemanager.posit.co"

## sysreqs_sudo
<default>
[1] TRUE

## sysreqs_db_update_timeout
<default>
Time difference of 5 secs

## sysreqs_lookup_system
<default>
[1] TRUE

## sysreqs_platform
<default>
[1] "aarch64-unknown-linux-gnu-ubuntu-23.10"

## dependencies
<default>
[1] "Depends"   "Imports"   "LinkingTo"

## sysreqs
<default>
[1] FALSE

## sysreqs_dry_run
<default>
[1] FALSE

## windows_archs
<default>
[1] "prefer-x64"

## use_bioconductor
<default>
[1] TRUE

## cran_mirror
<default>
[1] "https://cran.rstudio.com"

```
