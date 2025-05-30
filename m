From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Fri, 30 May 2025 18:20:09 +0000
Message-ID: <411870.rc2116382264@nixpkgs.nixlore.dev>
In-Reply-To: <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2116382264
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -1,133 +1,100 @@
> [...]
> +  '';
> +
> +  dependencies = [ certifi ];
> +
> +  pythonRemoveDeps = [
> +    # not avalilable in nixpkgs
> +    "apache-bookkeeper-client"
> +  ];

```suggestion
```
