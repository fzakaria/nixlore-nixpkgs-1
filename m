From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik-radius-outpost: init 2024.2.2
Date: Thu, 23 May 2024 11:50:37 +0000
Message-ID: <313912.rc1611557914@nixpkgs.nixlore.dev>
In-Reply-To: <313912.rc1611545839@nixpkgs.nixlore.dev>
References: <313912@nixpkgs.nixlore.dev> <313912.rc1611545839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313912#discussion_r1611557914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/radius.nix b/pkgs/by-name/au/authentik/radius.nix
> @@ -0,0 +1,18 @@
> [...]
> +  vendorHash = "sha256-UIJBCTq7AJGUDIlZtJaWCovyxlMPzj2BCJQqthybEz4=";
> +
> +  CGO_ENABLED = 0;
> +
> +  subPackages = [ "cmd/radius" ];
> +
> +  meta = authentik.meta // {
> +    description = "The authentik radius outpost. Needed for the extendal radius API.";

```suggestion
    description = "Authentik radius outpost which is used for the external radius API";
```
