From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework-tidy: init at 4.11.0
Date: Sat, 23 Mar 2024 17:17:08 +0000
Message-ID: <298365.rc1536664249@nixpkgs.nixlore.dev>
In-Reply-To: <298365.patch.b7815d7f94b9@nixpkgs.nixlore.dev>
References: <298365@nixpkgs.nixlore.dev> <298365.patch.b7815d7f94b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298365#discussion_r1536664249
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-tidy/default.nix b/pkgs/development/python-modules/robotframework-tidy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MarketSquare";
> +    repo = "robotframework-tidy";
> +    rev = "${version}";
> +    hash = "sha256-pWW7Ex184WgnPfqHg5qQjfE+9UPvCmE5pwkY8jrp9bI=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
