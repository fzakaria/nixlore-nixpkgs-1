From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 19:52:49 +0000
Message-ID: <301354.rc1581474316@nixpkgs.nixlore.dev>
In-Reply-To: <301354.r2025322254@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.r2025322254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581474316
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/role.bash b/pkgs/by-name/li/libiconv-darwin/role.bash

I take it this is a copy of `pkgs/build-support/setup-hooks/role.bash` and that because of by-name not allowing references outside of the by-name hierarchy?

This seems rather an ugly solution, is there really no way to avoid copying this to every package that might need it?
