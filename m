From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloak-pt: init at 2.9.0
Date: Sun, 10 Mar 2024 15:41:43 +0000
Message-ID: <294662.rc1518883148@nixpkgs.nixlore.dev>
In-Reply-To: <294662.patch.59c11c6cabff@nixpkgs.nixlore.dev>
References: <294662@nixpkgs.nixlore.dev> <294662.patch.59c11c6cabff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294662#discussion_r1518883148
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloak-pt/package.nix b/pkgs/by-name/cl/cloak-pt/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-xyzFsk1frnj+HbYpXTjrZzD1NM5mokNv6maCA4CsT/w=";
> +
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-X main.version=master(6b08af0)"

```suggestion
    "-X main.version=${version}"
```
