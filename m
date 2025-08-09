From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Sat, 09 Aug 2025 15:24:00 +0000
Message-ID: <393351.rc2264820118@nixpkgs.nixlore.dev>
In-Reply-To: <393351.patch.3d6bcc3c4e30@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.patch.3d6bcc3c4e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2264820118
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-fixture-classes/default.nix b/pkgs/development/python-modules/pytest-fixture-classes/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "pytest-fixture-classes";
> +    tag = version;
> +    hash = "sha256-A3HsDhCGxoJnkl841tZ/7lIn8UyGy5NRjVWODZV7aOQ=";
> +  };
> +
> +  build-system = [ poetry-core ];
> +
> +  nativeBuildInputs = [ pytestCheckHook ];

Same here
