From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Tue, 22 Oct 2024 12:32:00 +0000
Message-ID: <348821.rc1810637838@nixpkgs.nixlore.dev>
In-Reply-To: <348821.rc1810610720@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev> <348821.rc1810610720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#discussion_r1810637838
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "msedgedriver";
> +  # finding a version that has all 4 builds is a pain
> +  # https://msedgewebdriverstorage.z22.web.core.windows.net/?form=MA13LH
> +  version = "130.0.2849.1";

Do we have an API to query versions of MS EDGE perhaps?
