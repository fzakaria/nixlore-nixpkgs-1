From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 02 Jan 2024 05:26:39 +0000
Message-ID: <267461.rc1439161974@nixpkgs.nixlore.dev>
In-Reply-To: <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1439161974
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marcel/package.nix b/pkgs/by-name/ma/marcel/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "marcel";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-x+uDPtC7YVRFN+MY6MZYz3Yq/3Ub7pry559bot+rUKM=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    bash
> +  ] ++ (with python3.pkgs; [

```suggestion
  ] ++ (with python3Packages; [
```
