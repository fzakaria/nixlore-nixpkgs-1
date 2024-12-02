From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fishPlugins: init multiple fish shell plugins
Date: Mon, 02 Dec 2024 19:43:48 +0000
Message-ID: <361183.rc1866513031@nixpkgs.nixlore.dev>
In-Reply-To: <361183.patch.3829fa99cc6e@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev> <361183.patch.3829fa99cc6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183#discussion_r1866513031
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/node-binpath.nix b/pkgs/shells/fish/plugins/node-binpath.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "oh-my-fish";
> +    repo = "plugin-node-binpath";
> +    rev = "v${version}";
> +    hash = "sha256-B7Ze0a5Zp+5JVsQUOv97mKHh5wiv3ejsDhJMrK7YOx4=";
> +  };
> +
> +  meta = with lib; {

Avoid with lib;
```suggestion
  meta = {
```
