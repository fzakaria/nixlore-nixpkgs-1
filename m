From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Thu, 27 Feb 2025 22:35:08 +0000
Message-ID: <358646.rc1974432438@nixpkgs.nixlore.dev>
In-Reply-To: <358646.patch.75f83b13f608@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev> <358646.patch.75f83b13f608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#discussion_r1974432438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -462,8 +462,11 @@
> 
>  - `gerbera` now has wavpack support.
> 
> +- A toggle has been added under `users.users.<name>.enable` to allow toggling individual users conditionally. If set to false, the user account will not be created.
> +
>  - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
> 
> +

```suggestion
```
