From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 09:05:16 +0000
Message-ID: <381653.rc1954100391@nixpkgs.nixlore.dev>
In-Reply-To: <381653.rc1954060379@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev> <381653.rc1954060379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#discussion_r1954100391
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pykickstart/package.nix b/pkgs/by-name/py/pykickstart/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [
> +    gettext
> +    git
> +  ];
> +

What do you mean by "We don't carry a few packages necessary for testing"?
If you need specific test dependencies, you can add them to this `nativeCheckInputs` list.
Maybe I misunderstood your statement though.
