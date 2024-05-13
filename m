From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirikali: 1.5.1 -> 1.6.0
Date: Mon, 13 May 2024 08:45:06 +0000
Message-ID: <310323.rc1598098390@nixpkgs.nixlore.dev>
In-Reply-To: <310323.patch.62904741c4db@nixpkgs.nixlore.dev>
References: <310323@nixpkgs.nixlore.dev> <310323.patch.62904741c4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310323#discussion_r1598098390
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

If `sirikali` depends on those, shouldn't the wrapper args be kept, rather than hope those drvs are in whatever environment `sirikali` is ran from?
