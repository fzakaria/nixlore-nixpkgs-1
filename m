From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conjure-tor: init at 0-unstable-2024-11-11
Date: Sun, 22 Dec 2024 18:01:28 +0000
Message-ID: <367417.rc1895011113@nixpkgs.nixlore.dev>
In-Reply-To: <367417.patch.fdc1faed2944@nixpkgs.nixlore.dev>
References: <367417@nixpkgs.nixlore.dev> <367417.patch.fdc1faed2944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367417#discussion_r1895011113
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conjure-tor/package.nix b/pkgs/by-name/co/conjure-tor/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-WC9QEgwhu7ynf2p8SXzMf8JNp6ZzF4S9Lk2SjUWj2lU=";
> +  };
> +
> +  vendorHash = "sha256-vdcpNYa2gjacK0DMQ6VP9kX6f10JOHn8+Wr1Ql+lI7o=";
> +
> +  meta = {
> +    homepage = "https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/conjure";
> +    description = "Conjure is a refraction networking system that routes traffic to endpoints in an ISP's unused IP address space";

```suggestion
    description = "Refraction networking system that routes traffic to endpoints in an ISP's unused IP address space";
```
