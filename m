From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spsdk: 2.2.1 -> 2.4.0
Date: Thu, 28 Nov 2024 00:04:02 +0000
Message-ID: <359513.rc1861358509@nixpkgs.nixlore.dev>
In-Reply-To: <359513.rc1860902393@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev> <359513.rc1860902393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513#discussion_r1861358509
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libuuu/default.nix b/pkgs/development/python-modules/libuuu/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "A python wraper for libuuu";
> +    homepage = "https://pypi.org/project/libuuu/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    badPlatforms = [
> +      # The pypi archive does not contain the pre-built library for these platforms

I believe you could create a new package and use the existing one to provide the source. So, we would update them together. I don't know if anyone has other thoughts about that?
