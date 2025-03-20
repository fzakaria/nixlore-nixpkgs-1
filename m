From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kernel: Module inclusion improvements
Date: Thu, 20 Mar 2025 09:57:00 +0000
Message-ID: <375975.rc2005218608@nixpkgs.nixlore.dev>
In-Reply-To: <375975.patch.98652f9a901a@nixpkgs.nixlore.dev>
References: <375975@nixpkgs.nixlore.dev> <375975.patch.98652f9a901a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375975#discussion_r2005218608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -135,6 +135,14 @@ merging is handled.
>      problems.
>      :::
>  
> +`types.attrNamesToTrue`

Can we add an example here?
