From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins.fifc: add required runtime dependencies, 0.1.1 -> 0.1.1-unstable-2024-04-07
Date: Sun, 12 May 2024 09:33:44 +0000
Message-ID: <310552.rc1597598657@nixpkgs.nixlore.dev>
In-Reply-To: <310552.rc1597303764@nixpkgs.nixlore.dev>
References: <310552@nixpkgs.nixlore.dev> <310552.rc1597303764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310552#discussion_r1597598657
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -1,23 +1,37 @@
>  {
>    lib,
> +  pkgs,

> Sorry, I don't understand what you mean. Did you try my suggestion?

I'm sorry to made you misunderstood. Previous comment was reply to @Cryolitia.

I tried your suggestion, and Nix report "undefined variable 'pkgs'". So I tried to add 'pkgs' to `plugins/default.nix`, it works. But I think this is not conform to "keep minimum".
