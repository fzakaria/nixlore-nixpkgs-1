From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colour-science: init at 0.4.6
Date: Thu, 28 Nov 2024 14:56:33 +0000
Message-ID: <280956.rc1862341397@nixpkgs.nixlore.dev>
In-Reply-To: <280956.patch.f57220bf396b@nixpkgs.nixlore.dev>
References: <280956@nixpkgs.nixlore.dev> <280956.patch.f57220bf396b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280956#discussion_r1862341397
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colour-science/default.nix b/pkgs/development/python-modules/colour-science/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "colour-science";
> +    repo = "colour";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-kjJc6D4jhvAJh6rIVvKO2bw++K3XlfjD4Djav6778lk=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
