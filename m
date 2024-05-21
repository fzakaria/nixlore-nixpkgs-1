From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirikali: 1.5.1 -> 1.6.0
Date: Tue, 21 May 2024 18:35:16 +0000
Message-ID: <310323.rc1608783190@nixpkgs.nixlore.dev>
In-Reply-To: <310323.rc1598098390@nixpkgs.nixlore.dev>
References: <310323@nixpkgs.nixlore.dev> <310323.rc1598098390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310323#discussion_r1608783190
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirikali/package.nix b/pkgs/by-name/si/sirikali/package.nix
> @@ -1,80 +1,52 @@
> [...]
> -      cryfs
> -      encfs
> -      fscrypt-experimental
> -      gocryptfs
> -      securefs
> -      sshfs
> -    ]}''
> -  ];

My thought was: when I only want to use gocryptfs with sirikali, then I only install gocryptfs  
and not all filesystems are bundled, when I only want one 
  
but I guess it is easier to use, when all filesystems are part of the pkg
