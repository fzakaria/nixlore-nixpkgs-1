From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: init at 2.11.3
Date: Thu, 17 Oct 2024 15:29:10 +0000
Message-ID: <301821.rc1804998589@nixpkgs.nixlore.dev>
In-Reply-To: <301821.patch.2d867a95b330@nixpkgs.nixlore.dev>
References: <301821@nixpkgs.nixlore.dev> <301821.patch.2d867a95b330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301821#discussion_r1804998589
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypseus-singe/package.nix b/pkgs/by-name/hy/hypseus-singe/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  pname = "hypseus-singe";
> +  version = "2.11.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "DirtBagXon";
> +    repo = "hypseus-singe";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-ZAEoQJRSi6DHIqltl8y3+tLEBZsJglhiagzJzpVuqzY=";

```suggestion
    hash = "sha256-hLl+/tJrBXo6m/cJxmn2bSLXcNLM8B6SKrM702Z8K8E=";
```
