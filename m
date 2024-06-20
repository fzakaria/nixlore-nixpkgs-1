From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers-list: create a field `inactivityReason`
Date: Thu, 20 Jun 2024 09:36:47 +0000
Message-ID: <310759.rc1647283941@nixpkgs.nixlore.dev>
In-Reply-To: <310759.patch.aad34d1ad86d@nixpkgs.nixlore.dev>
References: <310759@nixpkgs.nixlore.dev> <310759.patch.aad34d1ad86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310759#discussion_r1647283941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -21049,6 +21087,11 @@
>      github = "viric";
>      githubId = 66664;
>      name = "Lluís Batlle i Rossell";
> +    inactivityReason = ''
> +      No new activity since at least 2018-07-22.
> +
> +      Registered at 2024-06-19 by AndersonTorres.

Isn't the git history enough for this?
