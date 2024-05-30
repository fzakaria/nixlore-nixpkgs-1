From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simp: init at 3.5.3
Date: Thu, 30 May 2024 17:25:56 +0000
Message-ID: <315825.rc1621172412@nixpkgs.nixlore.dev>
In-Reply-To: <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev> <315825.patch.cf949dce2c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825#discussion_r1621172412
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simp/package.nix b/pkgs/by-name/si/simp/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-NALVHcU+NhCT5w+pn6WhP+cFGPuDhnPt+IDNHN/oqls=";
> +  };
> +
> +  cargoHash = "sha256-Wp50ldXGy7MLQTnvZDx3LIr8jLBpkoCrh0/xPowIn54=";
> +
> +  nativeBuildInputs = [
> +    pkg-config

```suggestion
    autoPatchelfHook
```
