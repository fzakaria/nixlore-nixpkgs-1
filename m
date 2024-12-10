From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: init at 0-unstable-2024-12-10
Date: Tue, 10 Dec 2024 20:41:57 +0000
Message-ID: <363738.rc1878824940@nixpkgs.nixlore.dev>
In-Reply-To: <363738.rc1876906490@nixpkgs.nixlore.dev>
References: <363738@nixpkgs.nixlore.dev> <363738.rc1876906490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363738#discussion_r1878824940
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-Ig4Amc9zc6rfwh4CyBhhk05/5Y8JpBT8OflxHXtTuOs=";
> +  };
> +
> +  vendorHash = "sha256-kg5b3tzwyAhn00GwdUDf4OdYZvCJZHgkgpzHFWy5SxI=";
> +
> +  doCheck = false; # NOTE: Tests are disabled due to a bug in the tests upstream. Uncomment when the bug is fixed.

The failing tests, caused by unstable output of the tool, have been removed entirely by the upstream, as per https://github.com/idursun/jjui/issues/3. Therefore, disabling the tests in no longer necessary.
