From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Sun, 06 Apr 2025 19:41:52 +0000
Message-ID: <396255.rc2030243896@nixpkgs.nixlore.dev>
In-Reply-To: <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev> <396255.patch.f1fc556927e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255#discussion_r2030243896
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "FernandoCelmer";
> +    repo = pname;
> +    rev = "6a9971496ca8b7f53d0c78fe7859ca266583f866";
> +    hash = "sha256-opl+8BRejr/cs3TrhFMZK9Xbq96kEQ6qVhI3EKDn858=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
