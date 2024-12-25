From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suyu: init at 0.0.4
Date: Wed, 25 Dec 2024 18:34:20 +0000
Message-ID: <368117.rc1897446679@nixpkgs.nixlore.dev>
In-Reply-To: <368117.patch.f8289f040130@nixpkgs.nixlore.dev>
References: <368117@nixpkgs.nixlore.dev> <368117.patch.f8289f040130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368117#discussion_r1897446679
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suyu/package.nix b/pkgs/by-name/su/suyu/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-HKKq1Dw5R8E1lUX/IK688XSyRDmKlEKy/lJNV1nTST4=";
> +    fetchSubmodules = false;
> +    leaveDotGit = true;
> +  };
> +
> +  patches = [
> +    ./fix-debugger.patch

Please add comments about why each patch is necessary.
