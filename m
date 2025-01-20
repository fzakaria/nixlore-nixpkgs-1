From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init-script-builder fix build
Date: Mon, 20 Jan 2025 07:28:40 +0000
Message-ID: <375160.rc1921911659@nixpkgs.nixlore.dev>
In-Reply-To: <375160.patch.1ab18da1979c@nixpkgs.nixlore.dev>
References: <375160@nixpkgs.nixlore.dev> <375160.patch.1ab18da1979c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375160#discussion_r1921911659
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/init-script/init-script-builder.sh b/nixos/modules/system/boot/loader/init-script/init-script-builder.sh
> @@ -27,9 +27,6 @@ tmpOther="$targetOther.tmp"
> 
>  configurationCounter=0
> -numAlienEntries=`cat <<EOF | egrep '^[[:space:]]*title' | wc -l
> -@extraEntries@
> -EOF`

Looks like this was introduced in the initial commit for that file in 4ff6821a03680ad92db08701555be3a6f5c735e3 but never ever used...
