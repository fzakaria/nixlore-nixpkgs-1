From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add: bdt (boring data tool)
Date: Fri, 22 Mar 2024 23:00:56 +0000
Message-ID: <297786.rc1536299466@nixpkgs.nixlore.dev>
In-Reply-To: <297786@nixpkgs.nixlore.dev>
References: <297786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297786#discussion_r1536299466
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bdt/default.nix b/pkgs/applications/misc/bdt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "5c6730a8e3cd43c7847aef76b499197730cded58";
> +    hash = "sha256-gUKsJwbpMPSO+KPqyJRodrRLjUpTh/y6C2xhrgvJFKk=";
> +  };
> +
> +  cargoHash = "sha256-4KrFhchoIB2N89m7HrL0xj2Z+u/6/6Onxa2wIAX18Io=";
> +
> +  meta = {
> +    description = "boring data tool. A CLI tool to query parquet, json and avro files.";

```suggestion
    description = "boring data tool. A CLI tool to query parquet, json and avro files";
```

description should not end in a period
