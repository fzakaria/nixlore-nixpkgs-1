From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: init
Date: Mon, 17 Feb 2025 07:57:41 +0000
Message-ID: <376100.rc1957767851@nixpkgs.nixlore.dev>
In-Reply-To: <376100.patch.3403819b4d52@nixpkgs.nixlore.dev>
References: <376100@nixpkgs.nixlore.dev> <376100.patch.3403819b4d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376100#discussion_r1957767851
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -12,6 +12,13 @@
> [...]
>    `rustPlatform.buildRustPackage` users must set `useFetchCargoVendor` to `true` and regenerate the `cargoHash`.
>  
> +- NetBox was updated to `>= 4.2.0`. Have a look at the breaking changes
> +  of the [4.1 release](https://github.com/netbox-community/netbox/releases/tag/v4.1.0)
> +  and the [4.2 release](https://github.com/netbox-community/netbox/releases/tag/v4.2.0),
> +  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_2;` in your configuration.
> +
> +- NetBox `4.0.0` was removed. Please upgrade to either `4.1` or `4.2`.

I think 4.1 won't be supported by upstream, let's suggest people to upgrade to 4.2

```suggestion
- NetBox `4.0.0` was removed. Please upgrade to NetBox `4.2`.
```
