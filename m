From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Wed, 30 Apr 2025 17:18:03 +0000
Message-ID: <390952.rc2069139828@nixpkgs.nixlore.dev>
In-Reply-To: <390952.rc2061544469@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.rc2061544469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2069139828
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1185,6 +1214,12 @@ let
>        inherit contents;
>      };
>  
> +  /**
> +    Return a definition with file location information.

I'd not resolve this within this PR: https://github.com/NixOS/nixpkgs/pull/390983
Was already merged, maybe i was missing the rebase. 
I'll try to make a seperate PR out of this to improve mkDefinition docs
