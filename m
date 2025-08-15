From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tensorpotential: init at 0.5.1
Date: Fri, 15 Aug 2025 19:42:15 +0000
Message-ID: <420514.rc2279758926@nixpkgs.nixlore.dev>
In-Reply-To: <420514.rc2279737381@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev> <420514.rc2279737381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514#discussion_r2279758926
X-GitHub-Login: Sigmanificient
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

What do you think should be done about this?
