From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.dbt-semantic-interfaces: init at 0.2.2 , add dep to dbt-core; fix builds
Date: Mon, 20 Nov 2023 20:03:27 +0000
Message-ID: <268081.rc1399691529@nixpkgs.nixlore.dev>
In-Reply-To: <268081.rc1398311497@nixpkgs.nixlore.dev>
References: <268081@nixpkgs.nixlore.dev> <268081.rc1398311497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268081#discussion_r1399691529
X-GitHub-Login: pbsds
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

eh, you can add me as maintainer
