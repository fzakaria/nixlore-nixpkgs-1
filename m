From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 02:43:14 +0000
Message-ID: <341643.rc1772484603@nixpkgs.nixlore.dev>
In-Reply-To: <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1772484603
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "alive2";
> +  version = "unstable-2024-09-23";
> +
> +  src = fetchFromGitHub {
> +    owner = "AliveToolkit";
> +    repo = "alive2";
> +    rev = "05a964284056b38a6dc1f807e7acad64a0308328";
> +    sha256 = "sha256-9Wwt5p6Zg+A8CRs5DSMqxMmapNRBzdL5IzaqXp0drDA=";

Reported by ofborg:

```
error: hash mismatch in fixed-output derivation '/nix/store/h2743pzs9hfmbdldh4kdd62c6gkxwfga-source.drv':
         specified: sha256-9Wwt5p6Zg+A8CRs5DSMqxMmapNRBzdL5IzaqXp0drDA=
            got:    sha256-okKKUU7WLXLD9Hvsfoz+1HQWoyQ/bqRpBk5ogr7kSJA=
```
