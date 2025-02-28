From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Fri, 28 Feb 2025 17:14:26 +0000
Message-ID: <376100.rc1975754776@nixpkgs.nixlore.dev>
In-Reply-To: <376100.patch.3403819b4d52@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev> <376100.patch.3403819b4d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#discussion_r1975754776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -20,6 +20,13 @@
> [...]
>    `rustPlatform.buildRustPackage` users must set `useFetchCargoVendor` to `true` and regenerate the `cargoHash`.
>  
> +- NetBox was updated to `>= 4.2.0`. Have a look at the breaking changes
> +  of the [4.1 release](https://github.com/netbox-community/netbox/releases/tag/v4.1.0)
> +  and the [4.2 release](https://github.com/netbox-community/netbox/releases/tag/v4.2.0),
> +  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_2;` in your configuration.
> +
> +- NetBox `4.0.0` was removed. Please upgrade to `4.2`.

```suggestion
- NetBox version 4.0.X available as `netbox_4_0` was removed. Please upgrade to `4.2`.
```
