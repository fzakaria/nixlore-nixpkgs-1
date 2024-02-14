From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Wed, 14 Feb 2024 14:03:51 +0000
Message-ID: <288790.rc1489514886@nixpkgs.nixlore.dev>
In-Reply-To: <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1489514886
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
> @@ -0,0 +1,101 @@
> [...]
> +          "--datastore-endpoint=\"http://192.168.1.1:2379\""
> +          "--disable" "coredns"
> +          "--disable" "local-storage"
> +          "--disable" "metrics-server"
> +          "--disable" "servicelb"
> +          "--disable" "traefik"
> +          "--node-ip" "192.168.1.2"
> +          "--pause-image" "test.local/pause:local"

```suggestion
          "--pause-image" "test.local/pause:local"
```
@euank Thoughts?
