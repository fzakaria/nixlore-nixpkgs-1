From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Sun, 03 Aug 2025 20:21:50 +0000
Message-ID: <420043.rc2250123032@nixpkgs.nixlore.dev>
In-Reply-To: <420043.rc2178705760@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.rc2178705760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2250123032
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,82 @@
> [...]
> +              bool
> +              nonEmptyStr
> +              path
> +              int
> +            ])
> +          );
> +        options = {
> +          # space_left needs to be larger than admin_space_left, yet they default to be the same if left open.

maybe, and then i can still remove it. But the regex to match for definitions is quite strict, so there shouldn't be anything unexpected happening here.
