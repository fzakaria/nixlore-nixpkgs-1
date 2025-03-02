From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf: 135.0-1 -> 135.0.1-1
Date: Sun, 02 Mar 2025 17:22:22 +0000
Message-ID: <386426.rc1976675991@nixpkgs.nixlore.dev>
In-Reply-To: <386426.patch.2313e1d57e1b@nixpkgs.nixlore.dev>
References: <386426@nixpkgs.nixlore.dev> <386426.patch.2313e1d57e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386426#discussion_r1976675991
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
> @@ -1,11 +1,13 @@
> [...]
> -  "packageVersion": "135.0-1",
> +  "packageVersion": "135.0.1-1",
>    "source": {
> -    "rev": "135.0-1",
> -    "hash": "sha256-UyKfgu6/VAfPkLCjlGgG8SGAG/nOyoP3uyesXqLc5Dk"
> +    "rev": "135.0.1-1",
> +    "hash": "sha256-UyKfgu6/VAfPkLCjlGgG8SGAG/nOyoP3uyesXqLc5Dk",
> +    "sha256": "19w4734qbzhrsdhbzz9m82s7fhz1wndv0rkkbz6xjxwad94dgzy3"

```suggestion
```
`hash` already exists. Setting `sha256` results in no rebuilds.
