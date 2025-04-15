From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.ssprove: fix
Date: Tue, 15 Apr 2025 16:39:30 +0000
Message-ID: <398555.rc2045047256@nixpkgs.nixlore.dev>
In-Reply-To: <398555.patch.5a64923a2cf8@nixpkgs.nixlore.dev>
References: <398555@nixpkgs.nixlore.dev> <398555.patch.5a64923a2cf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398555#discussion_r2045047256
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
> @@ -9,6 +9,7 @@
>    mathcomp-experimental-reals,
>    extructures,
>    deriving,
> +  mathcomp-word

```suggestion
  mathcomp-word,
```
