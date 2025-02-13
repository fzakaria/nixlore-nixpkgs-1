From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem5, m5ops: init at 24.1.0.1
Date: Thu, 13 Feb 2025 22:26:58 +0000
Message-ID: <375739.rc1955299116@nixpkgs.nixlore.dev>
In-Reply-To: <375739.rc1955111185@nixpkgs.nixlore.dev>
References: <375739@nixpkgs.nixlore.dev> <375739.rc1955111185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375739#discussion_r1955299116
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18352,6 +18352,8 @@ with pkgs;
>      erlang = erlang_25;
>    };
>  
> +  m5ops = callPackage ../by-name/ge/gem5/m5ops.nix { };

Yeah, you're right, it needs to be package.nix. To be honest, I'm not sure. It probably needs its own directory, but someone more knowledgeable than me should answer that.
