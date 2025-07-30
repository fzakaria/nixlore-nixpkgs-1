From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshwifty: init at 0.4.0-beta-release
Date: Wed, 30 Jul 2025 13:19:16 +0000
Message-ID: <419484.rc2242673120@nixpkgs.nixlore.dev>
In-Reply-To: <419484.patch.8d0984def2c9@nixpkgs.nixlore.dev>
References: <419484@nixpkgs.nixlore.dev> <419484.patch.8d0984def2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419484#discussion_r2242673120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  sshwifty-ui = buildNpmPackage {
> +    pname = "sshwifty-ui";
> +    inherit version;
> +
> +    src = fetchFromGitHub {
> +      owner = "nirui";
> +      repo = "sshwifty";
> +      rev = version;

```suggestion
      tag = version;
```
