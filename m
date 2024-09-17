From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupe-krill: remove Cargo.lock, fix hashes
Date: Tue, 17 Sep 2024 19:41:48 +0000
Message-ID: <342348.rc1763805203@nixpkgs.nixlore.dev>
In-Reply-To: <342348.patch.51e70f4f9b42@nixpkgs.nixlore.dev>
References: <342348@nixpkgs.nixlore.dev> <342348.patch.51e70f4f9b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342348#discussion_r1763805203
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dupe-krill/default.nix b/pkgs/tools/filesystems/dupe-krill/default.nix
> @@ -8,13 +8,10 @@ rustPlatform.buildRustPackage rec {
>      owner = "kornelski";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-ceeKG45OQLxiYcwq2Kumbpd+lkyY+W/og1/6Zdpd3zo=";
> -    postFetch = ''
> -      cp ${./Cargo.lock} $out/Cargo.lock
> -    '';
> +    sha256 = "sha256-ze9OQHNtujzn2rY24bmFUkz5AYsjoMrwqm4jyQoF53Y=";

```suggestion
    hash = "sha256-ze9OQHNtujzn2rY24bmFUkz5AYsjoMrwqm4jyQoF53Y=";
```
