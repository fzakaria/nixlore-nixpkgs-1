From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Fri, 07 Feb 2025 21:23:00 +0000
Message-ID: <373863.c2644153389@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#issuecomment-2644153389
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also working for me, @keenanweaver could you share the output of 
```
strace -e openat bigpemu
```
