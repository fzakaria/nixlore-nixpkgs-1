From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 08:24:30 +0000
Message-ID: <322521.rc1658344286@nixpkgs.nixlore.dev>
In-Reply-To: <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1658344286
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -387,6 +407,11 @@ in mkLicense lset) ({
>      fullName  = "CeCILL-C Free Software License Agreement";
>    };
>  
> +  cronyx = {
> +    spdxId = "Cronyx";
> +    fullName = "Cronyx License";
> +  };

```
This software may be used, modified, copied, distributed, and sold,
in both source and binary form provided that the above copyright
and these terms are retained. Under no circumstances is the author
responsible for the proper functioning of this software, nor does
the author assume any responsibility for damages incurred with its use.
```

Seems obviously FOSS?
