From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnissa-horizon-client: init at 2412.0.0
Date: Wed, 05 Feb 2025 19:06:38 +0000
Message-ID: <377554.rc1943523789@nixpkgs.nixlore.dev>
In-Reply-To: <377554.patch.8b3fe878aa09@nixpkgs.nixlore.dev>
References: <377554@nixpkgs.nixlore.dev> <377554.patch.8b3fe878aa09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377554#discussion_r1943523789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -416,6 +416,8 @@
>  
>  - [`services.mongodb.enableAuth`](#opt-services.mongodb.enableAuth) now uses the newer [mongosh](https://github.com/mongodb-js/mongosh) shell instead of the legacy shell to configure the initial superuser. You can configure the mongosh package to use through the [`services.mongodb.mongoshPackage`](#opt-services.mongodb.mongoshPackage) option.
>  
> +- `omnissa-horizon-client` has been added as the rebrand of `vmware-horizon-client`. Changes currently are just file renames but could be more substantial going forwards. `vmware-horizon-client` will remain for this release and it's eventual removal shall appear in future release notes.

```suggestion
- `omnissa-horizon-client` has been added as the rebrand of `vmware-horizon-client`. `vmware-horizon-client` will remain for this release and it's eventual removal shall appear in future release notes.
```
