From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant-custom-components.spook: init at 3.0.1
Date: Sun, 23 Jun 2024 19:59:24 +0000
Message-ID: <322011.rc1650176292@nixpkgs.nixlore.dev>
In-Reply-To: <322011.patch.ca39b726c755@nixpkgs.nixlore.dev>
References: <322011@nixpkgs.nixlore.dev> <322011.patch.ca39b726c755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322011#discussion_r1650176292
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/spook/default.nix b/pkgs/servers/home-assistant/custom-components/spook/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = domain;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-ChHsevryWuim8BEFqXVkCOW9fGMrt5vol+B2SreMUws=";
> +  };
> +
> +  patches = [./remove-sub-integration-symlink-hack.patch];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```

Newer lingo with the same effect.
