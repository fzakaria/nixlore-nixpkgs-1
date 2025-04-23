From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: add meta.mainProgram
Date: Wed, 23 Apr 2025 19:18:39 +0000
Message-ID: <401168.c2825299915@nixpkgs.nixlore.dev>
In-Reply-To: <401168@nixpkgs.nixlore.dev>
References: <401168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401168#issuecomment-2825299915
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mainly to use `lib.getExe` instead of `lib.getExe' "sudo"`, for consistency reasons. Also, as sudo has a `meta.mainProgram`, I think it's valuable to have the same behavior.

But what will you do with that? The binary you'll get won't have the setuid bit set and so it won't be useful.
