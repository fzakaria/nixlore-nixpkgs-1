From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gclient2nix: init
Date: Sat, 05 Apr 2025 08:06:39 +0000
Message-ID: <395290.rc2029804993@nixpkgs.nixlore.dev>
In-Reply-To: <395290.rc2029505074@nixpkgs.nixlore.dev>
References: <395290@nixpkgs.nixlore.dev> <395290.rc2029505074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395290#discussion_r2029804993
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gclient2nix/gclient2nix.py b/pkgs/by-name/gc/gclient2nix/gclient2nix.py
> @@ -0,0 +1,226 @@
> [...]
> +        super().__init__()
> +        self.fetcher = "fetchFromGitiles"
> +        self.args = {
> +            "url": url,
> +            "rev": rev,
> +        }
> +
> +        if url == "https://chromium.googlesource.com/chromium/src.git":

Added a comment
