From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf: 135.0-1 -> 135.0.1-1
Date: Sun, 02 Mar 2025 17:23:59 +0000
Message-ID: <386426.rc1976676240@nixpkgs.nixlore.dev>
In-Reply-To: <386426.patch.2313e1d57e1b@nixpkgs.nixlore.dev>
References: <386426@nixpkgs.nixlore.dev> <386426.patch.2313e1d57e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386426#discussion_r1976676240
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
> @@ -1,11 +1,13 @@
> [...]
> +    "sha256": "19w4734qbzhrsdhbzz9m82s7fhz1wndv0rkkbz6xjxwad94dgzy3"
>    },
>    "firefox": {
> -    "version": "135.0",
> -    "hash": "sha256-gn4SqWLvR1EQia9EmPZev0L6V8ox23kL/X6agg0WuWA="
> +    "version": "135.0.1",
> +    "hash": "sha256-gn4SqWLvR1EQia9EmPZev0L6V8ox23kL/X6agg0WuWA=",
> +    "sha512": "9ff7c2ab6bc1660e339cdcd7745f8bdac5be25d3a79b9f0393385935270d7ef488599856bc38c22ae0b067389fa71a6999703b74804a6e0ea8265eb99788cea9"

```suggestion
```
Use `hash` instead.
