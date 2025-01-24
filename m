From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limo: 1.0.11 > 1.1
Date: Fri, 24 Jan 2025 13:56:09 +0000
Message-ID: <376325.rc1928714668@nixpkgs.nixlore.dev>
In-Reply-To: <376325.rc1928686158@nixpkgs.nixlore.dev>
References: <376325@nixpkgs.nixlore.dev> <376325.rc1928686158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376325#discussion_r1928714668
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix

Hm... Looking upstream, this variable does exist: https://github.com/limo-app/limo/blob/v1.1/CMakeLists.txt#L15


So I'm a little confused why cmake was complaining it is "unused". @TomaSajt thoughts?
