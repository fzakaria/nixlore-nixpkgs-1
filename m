From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix flask-mongoengine & flask-admin
Date: Sun, 12 Nov 2023 15:14:42 +0000
Message-ID: <266741.rc1390430584@nixpkgs.nixlore.dev>
In-Reply-To: <266741.patch.ee1cc8852371@nixpkgs.nixlore.dev>
References: <266741@nixpkgs.nixlore.dev> <266741.patch.ee1cc8852371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266741#discussion_r1390430584
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
> @@ -15,18 +15,20 @@
>  
>  buildPythonPackage rec {
>    pname = "flask-mongoengine";
> -  version = "1.0.0";
> +  version = "1.0.0-unstable-2023-11-10";

```suggestion
  version = "1.0.0-unstable-2022-08-16";
```
We need to adopt the commit date.
