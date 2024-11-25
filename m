From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nav: init at 1.2.1
Date: Mon, 25 Nov 2024 20:53:58 +0000
Message-ID: <356071.rc1857333378@nixpkgs.nixlore.dev>
In-Reply-To: <356071.patch.b9ad375933e3@nixpkgs.nixlore.dev>
References: <356071@nixpkgs.nixlore.dev> <356071.patch.b9ad375933e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356071#discussion_r1857333378
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nav/package.nix b/pkgs/by-name/na/nav/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +        aarch64-linux = "sha256-l3rKu3OU/TUUjmx3p06k9V5eN3ZDNcxbxObLqVQ2B7U=";
> +      }
> +      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [
> +    stdenv.cc.cc

```suggestion
    stdenv.cc.cc.lib
```
