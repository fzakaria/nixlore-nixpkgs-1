From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpt: updated version from 0.39.3 to 1.0.0-beta.49
Date: Thu, 17 Oct 2024 13:43:06 +0000
Message-ID: <297753.rc1804815171@nixpkgs.nixlore.dev>
In-Reply-To: <297753.patch.6b55b9705b37@nixpkgs.nixlore.dev>
References: <297753@nixpkgs.nixlore.dev> <297753.patch.6b55b9705b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297753#discussion_r1804815171
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kpt/default.nix b/pkgs/applications/networking/cluster/kpt/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "kpt";
> -  version = "0.39.3";
> +  version = "1.0.0-beta.49";

```suggestion
  version = "1.0.0-beta.55";
```
LGTM otherwise
