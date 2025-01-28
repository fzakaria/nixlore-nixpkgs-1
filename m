From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-injection-tester: init at dbcf85f
Date: Tue, 28 Jan 2025 11:11:46 +0000
Message-ID: <377489.rc1931976946@nixpkgs.nixlore.dev>
In-Reply-To: <377489.rc1931716543@nixpkgs.nixlore.dev>
References: <377489@nixpkgs.nixlore.dev> <377489.rc1931716543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377489#discussion_r1931976946
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -963,6 +963,8 @@ with pkgs;
>  
>    bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };
>  
> +  command-injection-tester = python3Packages.callPackage ../applications/misc/command-injection-tester { };
> +

I'd like to use nixpkgs' python ecosystem, yeah. Feel like doing it the standard way is preferable to rolling your own stuff, though I do agree it'd be nice if I could do that _and_ place it in /by-name/, as some other builders support.

Perhaps you know of an alternative? I've just been following the manual and wiki, I haven't really packaged anything Python in a while :)
