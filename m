From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: 0.0.9 -> 0.0.9-unstable-2024-08-15
Date: Wed, 21 Aug 2024 07:34:28 +0000
Message-ID: <334910.rc1724563832@nixpkgs.nixlore.dev>
In-Reply-To: <334910.patch.65b1b54ce2be@nixpkgs.nixlore.dev>
References: <334910@nixpkgs.nixlore.dev> <334910.patch.65b1b54ce2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334910#discussion_r1724563832
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/iamb/default.nix b/pkgs/applications/networking/instant-messengers/iamb/default.nix
> @@ -8,16 +8,16 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-UYc7iphpzqZPwhOn/ia7XvnnlIUvM7nSFBz67ZkXmNs=";
> +    rev = "54cb7991be526e2b8cd45e0a5b7cdb4a6d2e310b";
> +    hash = "sha256-CepMojqLh0VUnHkagMKGHnEJfA8/EIoGBVN2rRNyFko=";
>    };
>  
> -  cargoHash = "sha256-982FdK6ej3Bbg4R9e43VSwlni837ZK4rkMkoeYMyW8E=";
> +  cargoHash = "sha256-MBi6R/hyIvPvTet4IohgFWgRZQQTnxuS2JV3kfqxoyA=";

```suggestion
  cargoHash = "sha256-a5y8nNFixOxJPNDOzvFFRqVrY2jsirCud2ZJJ8OvRhQ=";
```
