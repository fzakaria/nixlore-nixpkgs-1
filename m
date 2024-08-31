From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.13.2 -> 0.14.1
Date: Sat, 31 Aug 2024 03:12:18 +0000
Message-ID: <337388.rc1739591974@nixpkgs.nixlore.dev>
In-Reply-To: <337388.patch.b51e706d6e34@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev> <337388.patch.b51e706d6e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388#discussion_r1739591974
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -201,6 +201,10 @@
>  
>  - `pkgs.nextcloud27` has been removed since it's EOL.
>  
> +- `frigate` was updated past 0.14.0. This release includes various breaking changes, so please go read the [release notes](https://github.com/blakeblackshear/frigate/releases/tag/v0.14.0).
> +   Most prominently access to the webinterface and API are now protected by authentication.. Retrieve the auto-created

```suggestion
   Most prominently access to the webinterface and API are now protected by authentication. Retrieve the auto-created
```
