From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Tue, 21 Jan 2025 21:35:33 +0000
Message-ID: <358646.rc1924392668@nixpkgs.nixlore.dev>
In-Reply-To: <358646.patch.75f83b13f608@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev> <358646.patch.75f83b13f608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#discussion_r1924392668
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -403,6 +403,8 @@
> 
>  - `gerbera` now has wavpack support.
> 
> +- A toggle has been added under the `users.users.<name>.enable` to allow toggling individual users conditionally. If set to false, the user account will not be created.

```suggestion
- A toggle has been added under `users.users.<name>.enable` to allow toggling individual users conditionally. If set to false, the user account will not be created.
```
