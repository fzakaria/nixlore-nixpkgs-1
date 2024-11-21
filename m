From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Thu, 21 Nov 2024 05:28:57 +0000
Message-ID: <357105.rc1851381697@nixpkgs.nixlore.dev>
In-Reply-To: <357105.rc1851345684@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev> <357105.rc1851345684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#discussion_r1851381697
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix

Yes, just like this https://github.com/NixOS/nixpkgs/blob/69fd9db72856a01f3230e3eb66f7f532e2566c50/nixos/modules/services/scheduling/scx.nix#L101-L106

I take it you have tested this with your configuration
