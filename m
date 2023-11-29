From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.mes: 0.24.2 -> 0.25
Date: Wed, 29 Nov 2023 16:45:24 +0000
Message-ID: <268839.rc1409587691@nixpkgs.nixlore.dev>
In-Reply-To: <268839.patch.e88693d8e432@nixpkgs.nixlore.dev>
References: <268839@nixpkgs.nixlore.dev> <268839.patch.e88693d8e432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268839#discussion_r1409587691
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/gen-sources.sh b/pkgs/os-specific/linux/minimal-bootstrap/mes/gen-sources.sh
> @@ -19,10 +19,9 @@ COMPILERS="mescc gcc"
>  
>  
>  format() {
> -  echo -n "[ "
> -  # Terrible hack to convert a newline-delimited string to space-delimited

I love it when value is created by removing a hack 🔧 🧰
