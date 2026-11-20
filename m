From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.consul: 1.7.1 -> 1.9.0
Date: Fri, 20 Nov 2026 16:17:28 +0000
Message-ID: <581789.rc4644826860@nixpkgs.nixlore.dev>
In-Reply-To: <581789.patch.7f6b41b103e9@nixpkgs.nixlore.dev>
References: <581789@nixpkgs.nixlore.dev> <581789.patch.7f6b41b103e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581789#discussion_r4644826860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120161728.iM6NjGobfICxWt7XGD2f0cvrE42Yp1P4tUKs7S2mY5s@z>

> diff --git a/pkgs/development/python-modules/consul/default.nix b/pkgs/development/python-modules/consul/default.nix
> @@ -111,6 +103,43 @@ buildPythonPackage rec {
> [...]
> +    "test_acl_token_expiration_ttl"
> +    "test_acl_bootstrap_already_done"
> +    "test_acl_login_unknown_auth_method"
> +    "test_acl_logout_invalid_token"
> +    "test_acl_role_crud"
> +    "test_acl_role_permission_denied"
> +    "test_acl_auth_method_crud"
> +    "test_acl_binding_rule_crud"

At this point we might as well ignore some files like https://github.com/criteo/py-consul/blob/60c331bbaaadc53e5f7a9e733487bec887db8470/tests/api/test_acl.py#L340

Are tests mostly failing clustered in files? If so please ignore those files.
