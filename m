From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Wed, 02 Oct 2024 21:58:02 +0000
Message-ID: <345192.rc1785291804@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1781787446@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1781787446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1785291804
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen_4_18/package.nix b/pkgs/by-name/xe/xen_4_18/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildXenPackage,
> +  ocaml-ng,
> +  slim ? false,
> +}:
> +
> +buildXenPackage.override
> +  {
> +    inherit slim;

I really don't think we should remove fat Xen at this time.
