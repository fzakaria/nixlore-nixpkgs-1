From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dqlite: build fail with "conflicting types for 'float_t'; have 'double'"
Date: Tue, 08 Jul 2025 20:18:55 +0000
Message-ID: <422385.c3050195135@nixpkgs.nixlore.dev>
In-Reply-To: <422385@nixpkgs.nixlore.dev>
References: <422385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422385#issuecomment-3050195135
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but lxd failed to start with
> 
> `Error: Failed to start dqlite server: raft_start(): io: LZ4 not available`
> 
> I don't know if I did the patch right, but if I did, then it looks like the patch is somehow breaking dqlite.

there's a workaround for that in https://github.com/NixOS/nixpkgs/issues/383962 ...
