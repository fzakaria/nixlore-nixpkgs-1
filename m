From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-darwin bootstrap-tools libc++.1.0.dylib LC_RPATH is wrong
Date: Sun, 10 Mar 2024 02:36:31 +0000
Message-ID: <294518.c1987047076@nixpkgs.nixlore.dev>
In-Reply-To: <294518@nixpkgs.nixlore.dev>
References: <294518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294518#issuecomment-1987047076
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks like it was fixed in the generation tools with PR https://github.com/NixOS/nixpkgs/pull/124228 but it seems like the aarch64 bootstrap-tools were never updated to match.
