From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hysteria: 2.1.1 -> 2.2.0
Date: Mon, 30 Oct 2023 12:52:40 +0000
Message-ID: <264301.rc1376165423@nixpkgs.nixlore.dev>
In-Reply-To: <264301.patch.8b87e7ec1653@nixpkgs.nixlore.dev>
References: <264301@nixpkgs.nixlore.dev> <264301.patch.8b87e7ec1653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264301#discussion_r1376165423
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -4,16 +4,16 @@
>  }:
>  buildGo121Module rec {

```suggestion
buildGoModule rec {
```
