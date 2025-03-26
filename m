From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Wed, 26 Mar 2025 03:31:44 +0000
Message-ID: <393188.rc2013332043@nixpkgs.nixlore.dev>
In-Reply-To: <393188.patch.f9aaabf8ad25@nixpkgs.nixlore.dev>
References: <393188@nixpkgs.nixlore.dev> <393188.patch.f9aaabf8ad25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393188#discussion_r2013332043
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorHash = "sha256-MK7lEBKMVZv4jbYY2Vf0zYjw7YV+13tB0HkO3tCqzEI=";
> +
> +  ldflags = [ "-X main.Version=${version}" ];
> +
> +  meta = {
> +    description = "Enables SSH to be used with OpenID Connect";
> +    homepage = "https://github.com/openpubkey/opkssh";

```suggestion
    homepage = "https://github.com/openpubkey/opkssh";
    changelog = "https://github.com/openpubkey/opkssh/releases/tag/v${version}";
```
