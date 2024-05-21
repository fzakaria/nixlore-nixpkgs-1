From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicost: init at 1.1.18
Date: Tue, 21 May 2024 14:13:16 +0000
Message-ID: <301782.rc1608411363@nixpkgs.nixlore.dev>
In-Reply-To: <301782.patch.23795f450159@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev> <301782.patch.23795f450159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782#discussion_r1608411363
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicost/package.nix b/pkgs/by-name/ki/kicost/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "hildogjr";
> +    repo = "KiCost";
> +    rev = "v${version}";
> +    hash = "sha256-mU8drY0D+zTGlrmvK/80in3QsXI8tgLSUKl3eFpaHS8=";
> +    fetchSubmodules = true;
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3.pkgs; [
```
