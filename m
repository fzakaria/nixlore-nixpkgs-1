From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: expose UsePAM and PrintMotd as options
Date: Tue, 23 Apr 2024 12:45:50 +0000
Message-ID: <305742.rc1576193223@nixpkgs.nixlore.dev>
In-Reply-To: <305742.rc1575765837@nixpkgs.nixlore.dev>
References: <305742@nixpkgs.nixlore.dev> <305742.rc1575765837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305742#discussion_r1576193223
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
> @@ -108,6 +108,23 @@ in {
>          };
>        };
>  
> +    server_nopam =

Good idea, I hadn't noticed the inconsistency, I just copied the last one.

I've applied that change. This was more fiddly than expected! Details in the commit message. :)
