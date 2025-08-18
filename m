From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tensorpotential: init at 0.5.1
Date: Mon, 18 Aug 2025 14:58:05 +0000
Message-ID: <420514.rc2282660255@nixpkgs.nixlore.dev>
In-Reply-To: <420514.rc2279737381@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev> <420514.rc2279737381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514#discussion_r2282660255
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -152,6 +152,11 @@ lib.mapAttrs mkLicense (
>        fullName = "Artistic License 2.0";
>      };
>  
> +    asl = {
> +      fullName = "Academic Software License";
> +      url = "https://github.com/ACEsuit/ACE.jl/blob/main/ASL.md";
> +    };
> +

> Is it likely to be used for more than just this one package?

I am not sure, but I'd say the answer is more no than yes: the license is relatively recent and not widely adopted from what I see (even among scientific software).
