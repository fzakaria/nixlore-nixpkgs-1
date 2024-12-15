From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyfdt: init at 0.3
Date: Sun, 15 Dec 2024 05:00:00 +0000
Message-ID: <322590.rc1885491592@nixpkgs.nixlore.dev>
In-Reply-To: <322590.rc1836941240@nixpkgs.nixlore.dev>
References: <322590@nixpkgs.nixlore.dev> <322590.rc1836941240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322590#discussion_r1885491592
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfdt/default.nix b/pkgs/development/python-modules/pyfdt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/superna9999/pyfdt";
> +    description = "Flattened device tree parser";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ralismark ];
> +  };
> +}

thanks for the suggestion! however, given that the those tests don't work, and aren't included in the pypi package, i'll just leave them out. pyfdt hasn't had any code changes in years and it's being used without problems
