From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik-radius-outpost: init 2024.2.2
Date: Thu, 23 May 2024 09:05:09 +0000
Message-ID: <313912.rc1611304581@nixpkgs.nixlore.dev>
In-Reply-To: <313912.patch.1a4fef851a70@nixpkgs.nixlore.dev>
References: <313912@nixpkgs.nixlore.dev> <313912.patch.1a4fef851a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313912#discussion_r1611304581
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/radius.nix b/pkgs/by-name/au/authentik/radius.nix
> @@ -0,0 +1,18 @@
> [...]
> +  vendorHash = "sha256-UIJBCTq7AJGUDIlZtJaWCovyxlMPzj2BCJQqthyb1z4=";
> +
> +  CGO_ENABLED = 0;
> +
> +  subPackages = [ "cmd/radius" ];
> +
> +  meta = authentik.meta // {
> +    description = "The authentik radius outpost. Needed for the extendal ldap API.";

I don't think radius provides the external ldap api
