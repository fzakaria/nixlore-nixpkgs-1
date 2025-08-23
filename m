From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Sat, 23 Aug 2025 11:59:11 +0000
Message-ID: <383225.c3216802820@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3216802820
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm open to fixing this properly. As I'd like to fix it once and correctly: Please suggest how to change the service (even if it might break legacy systems).

What's in this PR now is good IMO.

> If you have started using package when it was first released, you'd run into this issue. I have several systems which will break.

I still can't reproduce this.  I even checked out 53e51b19d48fb3e54b81c65caade88188d1cf31d (the initial PR for this module) as the starting point.  If you have a system where you can reproduce this problem, can you please share logs and directory listings of `/var/lib/` and `/var/lib/technitium-dns-server/` showing permissions?
