From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] villain: init at 2.1.0
Date: Tue, 06 Aug 2024 05:19:40 +0000
Message-ID: <330857.rc1704922636@nixpkgs.nixlore.dev>
In-Reply-To: <330857.patch.3c282dcb850e@nixpkgs.nixlore.dev>
References: <330857@nixpkgs.nixlore.dev> <330857.patch.3c282dcb850e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330857#discussion_r1704922636
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/villain/package.nix b/pkgs/by-name/vi/villain/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "Villain";
> +    rev = "v${version}";
> +    hash = "sha256-8MOpbyw4HEJMcv84bNkNLBSZfEmIm3RDSUi0s62t9ko=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
