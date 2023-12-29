From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: 2.2.0-961 -> 3.0.0-1018
Date: Fri, 29 Dec 2023 18:23:21 +0000
Message-ID: <277313.rc1438364414@nixpkgs.nixlore.dev>
In-Reply-To: <277313.patch.1939f59d8dc1@nixpkgs.nixlore.dev>
References: <277313@nixpkgs.nixlore.dev> <277313.patch.1939f59d8dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277313#discussion_r1438364414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -1,34 +1,31 @@
> [...]
>    dotnet-sdk = dotnetCorePackages.sdk_7_0;
>  
>    src = fetchFromGitHub {
> +    inherit sha256;
>      owner = "Samsung";
>      repo = pname;
>      rev = version;
> -    sha256 = hash;

```suggestion
    owner = "Samsung";
    repo = pname;
    rev = version;
    inherit hash;
```
