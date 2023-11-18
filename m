From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 03:56:44 +0000
Message-ID: <265783.rc1398062213@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398062213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +          useEmailPrefixSuffix = mkOption {
> +            type = types.bool;
> +            default = false;
> +            description = lib.mdDoc "If a user has no email address, combine a username prefix with a suffix value to form an email.";
> +          };
> +          emailPrefixAttribute = mkOption {
> +            type = types.str;
> +            description = lib.mdDoc "Attribute that has a users username.";

```suggestion
            description = lib.mdDoc "The attribute that contains the users username.";
```
