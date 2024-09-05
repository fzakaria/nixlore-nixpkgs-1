From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: move to by-name
Date: Thu, 05 Sep 2024 21:31:50 +0000
Message-ID: <339851.rc1746179858@nixpkgs.nixlore.dev>
In-Reply-To: <339851.rc1746178673@nixpkgs.nixlore.dev>
References: <339851@nixpkgs.nixlore.dev> <339851.rc1746178673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339851#discussion_r1746179858
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/update.sh b/pkgs/by-name/zo/zoom-us/update.sh
> @@ -4,7 +4,7 @@
>  set -eu -o pipefail
>  
>  scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
> -nixpkgs=$(realpath "$scriptDir"/../../../../..)
> +nixpkgs=$(realpath "$scriptDir"/../../../..)

I think as an upgrade script, it's fine. Perhaps some future person (yourself even) will cause this script to be made better.
