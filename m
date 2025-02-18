From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: 2.1.2 -> 2.2.2; fix build
Date: Tue, 18 Feb 2025 22:20:55 +0000
Message-ID: <383078.rc1960673573@nixpkgs.nixlore.dev>
In-Reply-To: <383078.patch.786885dcc2cd@nixpkgs.nixlore.dev>
References: <383078@nixpkgs.nixlore.dev> <383078.patch.786885dcc2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383078#discussion_r1960673573
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -4,27 +4,32 @@
> [...]
>  
> -  cargoHash = "sha256-KV7CdSEbmR7HIfKsS1sKsPqMz9Ku/rfbV8WmFkMC9oI=";
> +  cargoHash = "sha256-U2ZK9GlfTjXsA7Fjd288YDlqSZNl3vHryLG1FE/GH5c=";
>  
> -  nativeBuildInputs = [ protobuf ];
> +  nativeBuildInputs = [
> +    protobuf
> +    llvmPackages.clang

```suggestion
```
