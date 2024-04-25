From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugin.fish-git-abbr: init at 0.2.1-unstable-2023-06-19
Date: Thu, 25 Apr 2024 19:50:59 +0000
Message-ID: <297873.rc1580047878@nixpkgs.nixlore.dev>
In-Reply-To: <297873.patch.0ce2ba77bfc6@nixpkgs.nixlore.dev>
References: <297873@nixpkgs.nixlore.dev> <297873.patch.0ce2ba77bfc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297873#discussion_r1580047878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -64,3 +66,4 @@ lib.makeScope newScope (self: with self; {
>  } // lib.optionalAttrs config.allowAliases {
>    autopair-fish = self.autopair; # Added 2023-03-10
>  })
> +

```suggestion
```
