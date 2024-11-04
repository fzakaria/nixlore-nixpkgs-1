From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 05:04:57 +0000
Message-ID: <351902.rc1827197577@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827073433@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827073433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827197577
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1212,6 +1212,12 @@ lib.mapAttrs mkLicense ({
>      fullName = "TCL/TK License";
>    };
>  
> +  tost = {
> +    shortName = "TSL";
> +    fullName = "Tomorrow Open Source License";

> To date, USD has been distributed under what we called a modified Apache 2.0 License. We now have a new name for our license: the “Tomorrow Open Source License” or “TOST.”

as it is written on there blog. But I agree with you that we should name it after their official LICENSE text
