From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.requests-gssapi: init at 1.2.3
Date: Thu, 22 Feb 2024 18:53:31 +0000
Message-ID: <288070.rc1499747841@nixpkgs.nixlore.dev>
In-Reply-To: <288070.patch.88409e950fac@nixpkgs.nixlore.dev>
References: <288070@nixpkgs.nixlore.dev> <288070.patch.88409e950fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288070#discussion_r1499747841
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-gssapi/default.nix b/pkgs/development/python-modules/requests-gssapi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pythonImportCheck = [ "requests_gssapi" ];
> +
> +  meta = with lib; {
> +    description = "A GSSAPI authentication handler for python-requests";
> +    homepage = "https://github.com/pythongssapi/requests-gssapi";
> +    maintainers = with maintainers; [ javimerino ];
> +    license = [ licenses.isc ];
> +    platforms = platforms.all;

This is the default.

```suggestion
```
