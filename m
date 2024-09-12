From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-ui: init at 0.6.2
Date: Thu, 12 Sep 2024 13:49:29 +0000
Message-ID: <340662.rc1756914834@nixpkgs.nixlore.dev>
In-Reply-To: <340662.patch.061641eacf6f@nixpkgs.nixlore.dev>
References: <340662@nixpkgs.nixlore.dev> <340662.patch.061641eacf6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340662#discussion_r1756914834
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-ui/package.nix b/pkgs/by-name/wi/wireguard-ui/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    repo = "wireguard-ui";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-fK7l9I2s0zSxG1g1oQ1KjJZUcypwS9DxnNN7lhVI+1s=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/ngoduykhanh/wireguard-ui/commit/2fdafd34ca6c8f7f1415a3a1d89498bb575a7171.patch";

Needs name and hash. While we're at it, we can use

```suggestion
      url = "https://github.com/ngoduykhanh/wireguard-ui/commit/2fdafd34ca6c8f7f1415a3a1d89498bb575a7171.patch?full_index=1";
```

Which is recommended practice.
