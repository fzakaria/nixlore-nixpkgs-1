From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 22:26:44 +0000
Message-ID: <301354.rc1581586145@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581474316@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581474316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581586145
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/role.bash b/pkgs/by-name/li/libiconv-darwin/role.bash

Correct. It’s a(n intentional) limitation of the `by-name` hierarchy. If `build-support` were a package, I could reference it as `${build-support}/setup-hooks/role.bash`.
