From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quaternions-for-python: init at 1.1.3
Date: Fri, 01 Nov 2024 11:42:02 +0000
Message-ID: <312348.rc1825728995@nixpkgs.nixlore.dev>
In-Reply-To: <312348.patch.1e901ad25948@nixpkgs.nixlore.dev>
References: <312348@nixpkgs.nixlore.dev> <312348.patch.1e901ad25948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312348#discussion_r1825728995
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quaternions-for-python/default.nix b/pkgs/development/python-modules/quaternions-for-python/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zachartrand";
> +    repo = "Quaternions";
> +    rev = version;
> +    hash = "sha256-MAblzujhcxs3zEeEulSROqHzSJtqnA8o0LstumCZiiA=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
