From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Tue, 30 Dec 2025 14:30:32 +0000
Message-ID: <415364.rc2653128717@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653085438@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653085438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2653128717
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    tomlkit
> +    typing-extensions
> +    packaging
> +    diastatic-malt
> +    numpy
> +  ];
> +
> +  disabledTestPaths = [

The reason should be written here in the code
