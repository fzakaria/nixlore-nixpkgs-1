From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: unstable-2023-10-31 -> 0-unstable-2024-02-24
Date: Fri, 23 Feb 2024 20:41:55 +0000
Message-ID: <290962.rc1501146822@nixpkgs.nixlore.dev>
In-Reply-To: <290962.patch.03d9f0abb163@nixpkgs.nixlore.dev>
References: <290962@nixpkgs.nixlore.dev> <290962.patch.03d9f0abb163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290962#discussion_r1501146822
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
> @@ -5,13 +5,13 @@
>  
>  python3.pkgs.toPythonModule (python3.pkgs.buildPythonApplication rec {
>    pname = "searxng";
> -  version = "unstable-2023-10-31";
> +  version = "unstable-2024-02-23";

Should we change this to be `1.0.0-unstable-2024-02-23` to conform to the new versioning scheme?
