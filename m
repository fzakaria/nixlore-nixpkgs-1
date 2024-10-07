From: "albertodvp" <albertodvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Mon, 07 Oct 2024 18:53:24 +0000
Message-ID: <346917.rc1790722475@nixpkgs.nixlore.dev>
In-Reply-To: <346917.rc1790224181@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev> <346917.rc1790224181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917#discussion_r1790722475
X-GitHub-Login: albertodvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    parver
> +    pulumi
> +    semver
> +  ];
> +
> +  doCheck = false;

I copied this from a [similar package](https://github.com/NixOS/nixpkgs/blob/ea35048e5d734c549cff91baa0af8fcc51318885/pkgs/development/python-modules/pulumi-aws/default.nix#L37-L38) but it seems tests works there (I was wrongly assuming tests were similar). I've just removed that line. Thanks :)
