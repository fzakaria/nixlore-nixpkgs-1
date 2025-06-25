From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-leap: build on Darwin at 3.0.3
Date: Wed, 25 Jun 2025 23:26:38 +0000
Message-ID: <420038.rc2167801796@nixpkgs.nixlore.dev>
In-Reply-To: <420038.rc2167684256@nixpkgs.nixlore.dev>
References: <420038@nixpkgs.nixlore.dev> <420038.rc2167684256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420038#discussion_r2167801796
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix

Yeah. I think we should not enforce this in our CMakeLists, so if you want to create an issue on our tracker so that Nixpkgs *doesn't* need this patch; that may be prudent. My memory is absymal.
