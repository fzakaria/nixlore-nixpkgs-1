From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: move packages into their own modules
Date: Mon, 22 Apr 2024 01:05:35 +0000
Message-ID: <305864.rc1573996330@nixpkgs.nixlore.dev>
In-Reply-To: <305864.patch.f0b2aa735403@nixpkgs.nixlore.dev>
References: <305864@nixpkgs.nixlore.dev> <305864.patch.f0b2aa735403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305864#discussion_r1573996330
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -7,8 +7,6 @@
>  }:

I think some of these imports above are no longer needed?
