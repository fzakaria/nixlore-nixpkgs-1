From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Sun, 01 Sep 2024 01:07:48 +0000
Message-ID: <338703.rc1739944080@nixpkgs.nixlore.dev>
In-Reply-To: <338703.patch.19bd18f23554@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev> <338703.patch.19bd18f23554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#discussion_r1739944080
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -50,7 +50,7 @@
>    coreutils,
>  
>    # command line arguments which are always set e.g "--disable-gpu"
> -  commandLineArgs ? "",
> +  commandLineArgs ? "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'",

I'm open to this being non-configurable and moving to the derivation as well.
This will remove the following:
![image](https://github.com/user-attachments/assets/810def1c-1ba0-43d4-8e13-76b3304be301)
