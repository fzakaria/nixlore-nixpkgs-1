From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dsl2html: init at 0.1.5
Date: Fri, 08 Mar 2024 01:39:38 +0000
Message-ID: <292352.rc1517060402@nixpkgs.nixlore.dev>
In-Reply-To: <292352.patch.f9d40aef9fff@nixpkgs.nixlore.dev>
References: <292352@nixpkgs.nixlore.dev> <292352.patch.f9d40aef9fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292352#discussion_r1517060402
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dsl2html/default.nix b/pkgs/development/python-modules/dsl2html/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-LUtTMqQuwahIeMm9QvMe6rdHEw5LEjMQdyZFZvf/HRU=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
