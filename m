From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome-feeds: 0.16.2 -> 2.2.0; syndication-domination: init at 1.0-unstable-2023-03-25
Date: Thu, 20 Jun 2024 08:16:41 +0000
Message-ID: <320801.rc1647167331@nixpkgs.nixlore.dev>
In-Reply-To: <320801.patch.46653e00191b@nixpkgs.nixlore.dev>
References: <320801@nixpkgs.nixlore.dev> <320801.patch.46653e00191b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320801#discussion_r1647167331
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-feeds/package.nix b/pkgs/by-name/gn/gnome-feeds/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pyproject = false;
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "World";
> +    repo = "gfeeds";
> +    rev = version;
> +    sha256 = "sha256-XKwRFjz4ocH01mj8KshLGmGxbm/uvDiyYRf65KL0UFw=";

```suggestion
    hash = "sha256-XKwRFjz4ocH01mj8KshLGmGxbm/uvDiyYRf65KL0UFw=";
```
