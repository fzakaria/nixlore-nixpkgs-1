From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.atopile: init at 0.2.69
Date: Fri, 07 Mar 2025 23:32:30 +0000
Message-ID: <387962.rc1985841904@nixpkgs.nixlore.dev>
In-Reply-To: <387962.patch.929153f9ddf7@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev> <387962.patch.929153f9ddf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962#discussion_r1985841904
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/case-converter/default.nix b/pkgs/development/python-modules/case-converter/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "Case conversion library for Python";
> +    homepage = "https://github.com/chrisdoherty4/python-case-converter";

add changelog
