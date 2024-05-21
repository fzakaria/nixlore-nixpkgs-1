From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirikali: 1.5.1 -> 1.6.0
Date: Tue, 21 May 2024 15:35:16 +0000
Message-ID: <310323.rc1608541581@nixpkgs.nixlore.dev>
In-Reply-To: <310323.rc1598098390@nixpkgs.nixlore.dev>
References: <310323@nixpkgs.nixlore.dev> <310323.rc1598098390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310323#discussion_r1608541581
X-GitHub-Login: nicoonoclaste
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

> I thought it would be nicer to explicitly install the filesystem one wants If it is in PATH it will be found

Things won't be magically added to `PATH`.  For instance, in a checkout of your PR, when running `nix-shell --pure -I nixpkgs=. -p sirikali --run sirikali` none of the tools are listed as installed.

I don't understand, what was the intent for this change?
