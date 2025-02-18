From: "AaronVerDow" <AaronVerDow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flamelens: init at 0.3.1
Date: Tue, 18 Feb 2025 16:48:12 +0000
Message-ID: <382873.rc1960130019@nixpkgs.nixlore.dev>
In-Reply-To: <382873.rc1958980544@nixpkgs.nixlore.dev>
References: <382873@nixpkgs.nixlore.dev> <382873.rc1958980544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382873#discussion_r1960130019
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flamelens/package.nix b/pkgs/by-name/fl/flamelens/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "YS-L";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-cvsBeV9pdgr8V+82Fw/XZS1Ljq/7ff4JYMHnNxqNvOM=";
> +  };
> +
> +  useFetchCargoVendor = true;

I didn't include this option initially and the builds failed.  The logs suggested adding this option.
