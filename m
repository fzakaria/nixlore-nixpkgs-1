From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Fri, 19 Jan 2024 00:56:06 +0000
Message-ID: <280084.rc1458159088@nixpkgs.nixlore.dev>
In-Reply-To: <280084.patch.55961341e39e@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.patch.55961341e39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1458159088
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kp/kplex/package.nix b/pkgs/by-name/kp/kplex/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    install -D -m 0555 kplex $out/bin/kplex
> +  '';
> +
> +  meta = with lib; {
> +    description = "A multiplexer for various nmea 0183 interfaces";
> +    homepage = "https://www.stripydog.com/kplex/";

A changelog is nice to note down, when it exists.

```suggestion
    homepage = "https://www.stripydog.com/kplex/";
    changelog = "https://www.stripydog.com/kplex/changes.html";
```
