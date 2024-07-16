From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Tue, 16 Jul 2024 11:36:40 +0000
Message-ID: <326372.rc1679237354@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1679237354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,263 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.enableBasicAuth -> cfg.environmentFile != null;
> +        message = ''
> +          When enabling HTTP Basic Authentication with `services.gotenberg.enableBasicAuth`,
> +          you must provide an environment file(via `services.gotenberg.environmentFile`) with the appropriate environment variables set in it!
> +
> +          See `services.gotenberg.enableBasicAuth` for the names of those variables!

```suggestion
          See `services.gotenberg.enableBasicAuth` for the names of those variables.
```
no need to shout
