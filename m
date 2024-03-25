From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elisp bulk update
Date: Mon, 25 Mar 2024 09:40:05 +0000
Message-ID: <298699.rc1537306852@nixpkgs.nixlore.dev>
In-Reply-To: <298699.patch.0e904c2845d8@nixpkgs.nixlore.dev>
References: <298699@nixpkgs.nixlore.dev> <298699.patch.0e904c2845d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298699#discussion_r1537306852
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
> @@ -3915,10 +4009,10 @@
> [...]
>          pname = "org";
>          ename = "org";
> -        version = "9.6.19";
> +        version = "9.6.22";
>          src = fetchurl {
> -          url = "https://elpa.gnu.org/packages/org-9.6.19.tar";
> -          sha256 = "0ibgw0i7nsn589k0ynifwdp1f3ia6p8369myhjqgmwy392cwrcxg";
> +          url = "https://elpa.gnu.org/packages/org-9.6.22.tar";

Org mode just [releases][1] 9.6.23 to fix several critical vulnerabilities. The release is coordinated with emergency Emacs 29.3 release.

That version is in emacs-overlay now.  Could you update this PR to include that?

[1]: https://list.orgmode.org/87o7b3eczr.fsf@bzg.fr/T/#t
