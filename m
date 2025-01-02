From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crproxy: init module crproxy
Date: Thu, 02 Jan 2025 11:38:18 +0000
Message-ID: <356098.rc1900791248@nixpkgs.nixlore.dev>
In-Reply-To: <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev> <356098.patch.e4e88dfeaf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098#discussion_r1900791248
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crproxy.nix b/nixos/modules/services/networking/crproxy.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    userpass = mkOption {
> +      default = [ ];
> +      example = literalExpression ''
> +        [ "user1:password@docker.io" "user2:password@ghcr.io" ]
> +      '';
> +      type = types.listOf types.str;
> +      description = "Host and username and password -u user:pwd@host, which can access the registry that needs login.";

```suggestion
      description = "Credentials for registries that require authentication.";
```
Format is obvious from example
