From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at 1.11.0
Date: Wed, 06 Nov 2024 10:34:19 +0000
Message-ID: <353720.rc1830771829@nixpkgs.nixlore.dev>
In-Reply-To: <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
References: <353720@nixpkgs.nixlore.dev> <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353720#discussion_r1830771829
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    owner = "temporalio";
> +    repo = "sdk-python";
> +    rev = "1.8.0";
> +    hash = "sha256-xJIb+U3hV6DDvfbfY20U/4rE2z0XzaESkehtcvG6m50=";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };

Why is cargo lock used instead of `fetchCargoTarball`?
