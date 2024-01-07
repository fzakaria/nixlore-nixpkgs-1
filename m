From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osinfo-db: 20230308 -> 20231215
Date: Sun, 07 Jan 2024 10:52:38 +0000
Message-ID: <279266.rc1443982087@nixpkgs.nixlore.dev>
In-Reply-To: <279266.patch.0ee3eeedb357@nixpkgs.nixlore.dev>
References: <279266@nixpkgs.nixlore.dev> <279266.patch.0ee3eeedb357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279266#discussion_r1443982087
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/osinfo-db/default.nix b/pkgs/data/misc/osinfo-db/default.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "osinfo-db";
> -  version = "20230308";
> +  version = "20231215";
>  
>    src = fetchurl {
>      url = "https://releases.pagure.org/libosinfo/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-VGugTsxekzui1/PztDM6KYDUrk38UoSYm5xUdY8rkIg=";
> +    sha256 = "sha256-37fFl1zk7//ZKq3QAJSg98WTtBmI/aU5kV9kWfcWRVQ=";

```suggestion
    hash = "sha256-37fFl1zk7//ZKq3QAJSg98WTtBmI/aU5kV9kWfcWRVQ=";
```
