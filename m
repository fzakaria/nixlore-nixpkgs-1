From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcon-cli: init at 1.7.0
Date: Mon, 16 Jun 2025 02:36:33 +0000
Message-ID: <417108.rc2148948615@nixpkgs.nixlore.dev>
In-Reply-To: <417108.patch.752d6a93ba9f@nixpkgs.nixlore.dev>
References: <417108@nixpkgs.nixlore.dev> <417108.patch.752d6a93ba9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417108#discussion_r2148948615
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcon-cli/package.nix b/pkgs/by-name/rc/rcon-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildGoModule rec {
> +  pname = "rcon-cli";
> +  version = "1.7.0";
> +
> +  src = fetchFromGitHub {
> +    tag = "${version}";
> +    owner = "itzg";
> +    repo = "rcon-cli";

```suggestion
    owner = "itzg";
    repo = "rcon-cli";
    tag = "${version}";
```

Just stylistic
