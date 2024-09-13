From: "jugendhacker" <jugendhacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdroidserver: 2.3a1 -> 2.3a2
Date: Fri, 13 Sep 2024 10:01:00 +0000
Message-ID: <339722.rc1758574901@nixpkgs.nixlore.dev>
In-Reply-To: <339722.patch.f8fadd0c8a2a@nixpkgs.nixlore.dev>
References: <339722@nixpkgs.nixlore.dev> <339722.patch.f8fadd0c8a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339722#discussion_r1758574901
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -29,7 +30,7 @@
>  }:
>  
>  let
> -  version = "2.3a1";
> +  version = "2.3a1-unstable-2024-09-04";

I think this should rather be

```suggestion
  version = "unstable-2024-09-04";
```
