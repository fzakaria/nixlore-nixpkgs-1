From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 13:50:29 +0000
Message-ID: <345940.rc1786264694@nixpkgs.nixlore.dev>
In-Reply-To: <345940.rc1784925624@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.rc1784925624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1786264694
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cte/default.nix b/pkgs/development/python-modules/django-cte/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "test_alias_change_in_annotation"
> +    "test_attname_should_not_mask_col_name"
> +    "test_pickle_recursive_cte_queryset"
> +    "test_recursive_cte_query"
> +    "test_recursive_cte_reference_in_condition"
> +    "test_union_with_first"
> +    "test_union_with_select_related_and_first"
> +    "test_union_with_select_related_and_order"

You are right, but the tests require pynose and I tried for two hours to get them to work with pytest and had to give up now
