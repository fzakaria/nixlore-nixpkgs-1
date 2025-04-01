From: "OluchiTheAnalyst" <OluchiTheAnalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 10:35:30 +0000
Message-ID: <395109.rc2022598093@nixpkgs.nixlore.dev>
In-Reply-To: <395109.rc2022382775@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.rc2022382775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022598093
X-GitHub-Login: OluchiTheAnalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -1,33 +1,51 @@
> [...]
> -    maintainers = with lib.maintainers; [ supinie ];
> +    maintainers =
> +      with lib.maintainers;
> +      [
> +        supinie
> +        oluchitheanalyst
> +      ]
> +      ++ lib.teams.ngi.members;

hi @eljamm so do I delete it from the original file? or still keep it while i open a separate commit for it?
