From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display3d: init at 0.2.1
Date: Mon, 16 Dec 2024 23:03:32 +0000
Message-ID: <365657.rc1887688080@nixpkgs.nixlore.dev>
In-Reply-To: <365657.patch.2021b9b81570@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev> <365657.patch.2021b9b81570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657#discussion_r1887688080
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18935,6 +18935,12 @@
>      githubId = 93167100;
>      keys = [ { fingerprint = "9075 CEF8 9850 D261 6599  641A A2C9 36D5 B88C 139C"; } ];
>    };
> +  renpenguin = {

The change to the maintainers list should be in a separate commit preceeding the one adding the module, with title `maintainers: add renpenguin`
