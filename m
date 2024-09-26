From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: fix service startup reliablility
Date: Thu, 26 Sep 2024 20:29:32 +0000
Message-ID: <344642.rc1777698121@nixpkgs.nixlore.dev>
In-Reply-To: <344642.rc1777344474@nixpkgs.nixlore.dev>
References: <344642@nixpkgs.nixlore.dev> <344642.rc1777344474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344642#discussion_r1777698121
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -25,7 +25,6 @@ let
>      optional
>      subtractLists
>      types
> -    unique

I didn't want to create two commits for two single line changes. I removed it now.
