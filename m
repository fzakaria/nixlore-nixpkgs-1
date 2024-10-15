From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clps2c-compiler: init at 1.0.1
Date: Tue, 15 Oct 2024 11:53:42 +0000
Message-ID: <339716.rc1801021780@nixpkgs.nixlore.dev>
In-Reply-To: <339716.rc1763719581@nixpkgs.nixlore.dev>
References: <339716@nixpkgs.nixlore.dev> <339716.rc1763719581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339716#discussion_r1801021780
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clps2c-compiler/package.nix b/pkgs/by-name/cl/clps2c-compiler/package.nix
> @@ -0,0 +1,74 @@
> +{
> +  pkgs,

> I think it would be preferable to pass keystone here instead of using pkgs.

@Gigahawk what do you think about this?
