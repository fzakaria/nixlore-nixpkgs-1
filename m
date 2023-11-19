From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.dbt-semantic-interfaces: init at 0.2.2 , add dep to dbt-core; fix builds
Date: Sun, 19 Nov 2023 06:35:42 +0000
Message-ID: <268081.rc1398332716@nixpkgs.nixlore.dev>
In-Reply-To: <268081.rc1398311497@nixpkgs.nixlore.dev>
References: <268081@nixpkgs.nixlore.dev> <268081.rc1398311497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268081#discussion_r1398332716
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    hypothesis
> +  ];
> +
> +  pythonImportsCheck = [
> +    "dbt_semantic_interfaces"
> +  ];
> +
> +  meta = with lib; {

ok -- i do not want to maintain this. i think it should be maintained with dbt-core as it looks like it was split out of that code so it could be shared with another project.

i'll close the PR if I do not hear anything from the maintainers.
