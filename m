From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotestsum: 1.11.0 -> 1.12.0
Date: Thu, 31 Oct 2024 16:05:10 +0000
Message-ID: <349366.rc1824748810@nixpkgs.nixlore.dev>
In-Reply-To: <349366.patch.c972c7eabfa6@nixpkgs.nixlore.dev>
References: <349366@nixpkgs.nixlore.dev> <349366.patch.c972c7eabfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349366#discussion_r1824748810
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotestsum/package.nix b/pkgs/by-name/go/gotestsum/package.nix
> @@ -9,17 +9,14 @@ in
>  buildGoModule {
>    pname = "gotestsum";

```suggestion
  pname = "gotestsum";
  inherit version;
```
