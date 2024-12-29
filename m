From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moxide: init at 0.1.0
Date: Sun, 29 Dec 2024 16:20:30 +0000
Message-ID: <368597.rc1899158853@nixpkgs.nixlore.dev>
In-Reply-To: <368597.patch.35d4823c41ad@nixpkgs.nixlore.dev>
References: <368597@nixpkgs.nixlore.dev> <368597.patch.35d4823c41ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368597#discussion_r1899158853
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moxide/package.nix b/pkgs/by-name/mo/moxide/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "moxide";
> +  version = "0.1.0";
> +
> +  cargoHash = "sha256-MqJ3lxnzvvmNXEMgx0su8vRDXAZbNtPuuphNzjeMN+w=";
> +  src = fetchFromGitHub {
> +    owner = "dlurak";
> +    repo = "moxide";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
