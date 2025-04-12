From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnicli: init at 2025.4.0
Date: Sat, 12 Apr 2025 22:46:49 +0000
Message-ID: <397421.rc2040755551@nixpkgs.nixlore.dev>
In-Reply-To: <397421.patch.fe388d3f91d1@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev> <397421.patch.fe388d3f91d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421#discussion_r2040755551
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnicli/package.nix b/pkgs/by-name/om/omnicli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --skip internal::cache::up_environments::tests::up_environment::test_new_and_init \
> +      --skip internal::config::up::cargo_install::tests::install \
> +      --skip internal::config::up::github_release::tests::up
> +  '';
> +
> +  meta = {
> +    homepage = "https://omnicli.dev/";
> +    description = "The omnipotent dev tool";

```suggestion
    description = "Omnipotent dev tool";
```
See [README.md#meta-attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

> Not start with the definite or an indefinite article.
