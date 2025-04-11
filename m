From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-notification: init at 0.3.0
Date: Fri, 11 Apr 2025 20:44:04 +0000
Message-ID: <397636.rc2040275674@nixpkgs.nixlore.dev>
In-Reply-To: <397636.patch.ebd02c0cb508@nixpkgs.nixlore.dev>
References: <397636@nixpkgs.nixlore.dev> <397636.patch.ebd02c0cb508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397636#discussion_r2040275674
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = "colcon-notification";
> +    tag = version;
> +    hash = "sha256-78LruNk3KlHFgwujSbnbkjC24IN6jGnfRN+qdjvZh+k=";
> +  };
> +  build-system = [ setuptools ];
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
