From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Fri, 21 Mar 2025 08:39:28 +0000
Message-ID: <374527.rc2007092755@nixpkgs.nixlore.dev>
In-Reply-To: <374527.rc2001474479@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.rc2001474479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2007092755
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      "-DSCIPOptSuite_SOURCE_DIR=$out"
> +    )
> +  '';
> +  doCheck = true;
> +  meta = {
> +    maintainers = with lib.maintainers; [ fettgoenner ];
> +    description = "Branch-and-Price & Column Generation for Everyone";
> +    license = lib.licenses.lgpl3;

Ah, yes. I overlooked this.
