From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdkit: init at 1.40.4
Date: Tue, 08 Oct 2024 19:27:03 +0000
Message-ID: <345918.rc1792398972@nixpkgs.nixlore.dev>
In-Reply-To: <345918.patch.9d0f47a5bb8e@nixpkgs.nixlore.dev>
References: <345918@nixpkgs.nixlore.dev> <345918.patch.9d0f47a5bb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345918#discussion_r1792398972
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbdkit/package.nix b/pkgs/by-name/nb/nbdkit/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    done
> +  '';
> +
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
> +
> +  meta = {
> +    homepage = "https://gitlab.com/nbdkit/nbdkit";
> +    description = "NBD server with stable plugin ABI and permissive license.";

Please drop dot at the end of description. See https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-description.
