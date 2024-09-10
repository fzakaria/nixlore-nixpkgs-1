From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Tue, 10 Sep 2024 14:33:24 +0000
Message-ID: <340606.rc1752111294@nixpkgs.nixlore.dev>
In-Reply-To: <340606.rc1750120166@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.rc1750120166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1752111294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nodejs = nodejs_22;
> +
> +  nativeBuildInputs = [
> +    kpackage
> +    p7zip
> +    kwin
> +    git

zip would be a lot more unixy, so if that is easy to do I would prefer that.
