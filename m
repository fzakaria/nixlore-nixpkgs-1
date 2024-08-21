From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 00:29:45 +0000
Message-ID: <336137.rc1724132530@nixpkgs.nixlore.dev>
In-Reply-To: <336137.r2248937670@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.r2248937670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724132530
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -406,15 +411,28 @@ def add(self, args):
> [...]
>      def update(self, args):
>          """CSV spec"""
> -        print("the update member function should be overriden in subclasses")
> +        print("the update member function should be overridden in subclasses")
>  
> -    def get_current_plugins(self, nixpkgs) -> List[Plugin]:
> +    def get_current_plugins(
> +            self, config: FetchConfig, nixpkgs: str

Mind pushing a commit that does `ruff format` on this file? Getting a consistent style would be great.
