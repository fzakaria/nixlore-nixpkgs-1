From: "albertodvp" <albertodvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Tue, 08 Oct 2024 13:23:06 +0000
Message-ID: <346917.rc1791870233@nixpkgs.nixlore.dev>
In-Reply-To: <346917.rc1790224181@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev> <346917.rc1790224181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917#discussion_r1791870233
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

I've added that just to realize the upstream repo does not contain tests, I've reintroduced `doCheck = false` with an explicit comment, does it look good?
