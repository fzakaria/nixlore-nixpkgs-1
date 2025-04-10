From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfont: init at 7.2.1
Date: Thu, 10 Apr 2025 02:13:17 +0000
Message-ID: <397543.rc2036384983@nixpkgs.nixlore.dev>
In-Reply-To: <397543.patch.63c6cb10fc4b@nixpkgs.nixlore.dev>
References: <397543@nixpkgs.nixlore.dev> <397543.patch.63c6cb10fc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397543#discussion_r2036384983
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subfont/package.nix b/pkgs/by-name/su/subfont/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  env.PUPPETEER_SKIP_DOWNLOAD = true;
> +
> +  passthru.tests.version = testers.testVersion {
> +    inherit version;
> +    package = finalAttrs.finalPackage;
> +  };
> +
> +  meta = with lib; {

Sure 👍
