From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-surveyor: init at 0.5.4
Date: Tue, 07 May 2024 07:31:57 +0000
Message-ID: <308205.rc1591949051@nixpkgs.nixlore.dev>
In-Reply-To: <308205.patch.9111146e6171@nixpkgs.nixlore.dev>
References: <308205@nixpkgs.nixlore.dev> <308205.patch.9111146e6171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308205#discussion_r1591949051
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nats-surveyor/package.nix b/pkgs/by-name/na/nats-surveyor/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-7HJgSwsB7m1Y6U2+ZMQ0JHHdLge5v7wLjH5chlhB0F0=";
> +  };
> +
> +  vendorHash = "sha256-NjwUiommvCy5arr1QCcDjqnxuLwN3fsj3C1O6hZL2jw=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nats-io/nats-surveyor";
> +    description = "NATS Monitoring, Simplified.";

```suggestion
    description = "NATS Monitoring, Simplified";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> Not end with a period (or any punctuation for that matter).

`meta.description` should not end with a period.
