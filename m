From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tools: continue cleanup
Date: Sat, 21 Sep 2024 12:47:32 +0000
Message-ID: <343466.rc1769550984@nixpkgs.nixlore.dev>
In-Reply-To: <343466@nixpkgs.nixlore.dev>
References: <343466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343466#discussion_r1769550984
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-install-tools/default.nix b/pkgs/tools/nix/nixos-install-tools/default.nix
> @@ -19,6 +20,8 @@ in
>  (buildEnv {
>    name = "nixos-install-tools-${version}";
>    paths = lib.attrValues {
> +    inherit nixos-enter;
> +

```suggestion
```
