From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 10:33:40 +0000
Message-ID: <322521.rc1658490092@nixpkgs.nixlore.dev>
In-Reply-To: <322521.rc1658344286@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.rc1658344286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1658490092
X-GitHub-Login: quantenzitrone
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

yes i only included `free = true` with an with an explaination text for licenses that have debateable freeness
