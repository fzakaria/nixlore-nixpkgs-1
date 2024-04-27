From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 14:19:39 +0000
Message-ID: <301354.rc1581837985@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581474316@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581474316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581837985
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/role.bash b/pkgs/by-name/li/libiconv-darwin/role.bash

After some discussion on Matrix, I exposed the setup hooks from GNU libiconv for consumption in this derivation. That’s what the current Darwin libiconv is doing already, but it is doing so via direct path references. Now, it’s exposed as a passthru attribute, so it’s at least something libiconvReal can commit to supporting.
