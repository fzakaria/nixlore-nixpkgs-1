From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: 1.6.4 -> 1.6.5, opensnitch-ui: 1.6.4 -> 1.6.5
Date: Sun, 11 Feb 2024 22:13:25 +0000
Message-ID: <276468.rc1485674931@nixpkgs.nixlore.dev>
In-Reply-To: <276468.patch.31b9a9d18c47@nixpkgs.nixlore.dev>
References: <276468@nixpkgs.nixlore.dev> <276468.patch.31b9a9d18c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276468#discussion_r1485674931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensnitch/go.mod b/pkgs/by-name/op/opensnitch/go.mod
> @@ -1,19 +1,19 @@
>  module github.com/evilsocket/opensnitch/daemon

Why do we need to vendor this file? it exists uostream https://github.com/evilsocket/opensnitch/blob/master/daemon/go.mod
