From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem5, m5ops: init at 24.1.0.1
Date: Thu, 13 Feb 2025 23:04:05 +0000
Message-ID: <375739.rc1955329477@nixpkgs.nixlore.dev>
In-Reply-To: <375739.rc1955111185@nixpkgs.nixlore.dev>
References: <375739@nixpkgs.nixlore.dev> <375739.rc1955111185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375739#discussion_r1955329477
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18352,6 +18352,8 @@ with pkgs;
>      erlang = erlang_25;
>    };
>  
> +  m5ops = callPackage ../by-name/ge/gem5/m5ops.nix { };

:+1: ok. If you search for `by-name.*\{ \}` in `all-packages.nix` there are a couple other examples of this, so I'll leave it for now, but if someone has more information about the correct layout lmk.
