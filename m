From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 13:13:13 +0000
Message-ID: <296461.rc1562534066@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1562282767@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1562282767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562534066
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    fmt
> +    spdlog
> +    tl-expected
> +    nlohmann_json
> +    yaml-cpp
> +    simdjson
> +    reproc
> +    libsolv-with-conda

That one's on me too: I had specifically asked to avoid inline overrides so as not to hide complexity.

> Why not just turn on conda support all the time?

I guess that's a reasonable alternative
