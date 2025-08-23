From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Sat, 23 Aug 2025 06:01:09 +0000
Message-ID: <383225.c3216353368@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3216353368
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read the docs and I understand a lot better how `DynamicUser` works. For `StateDirectory`:
> 
> I think `BindPaths=/var/lib/technitium-dns-server` was always a bad idea because this is the directory that will be created for `StateDirectory`.

I'm open to fixing this properly. As I'd like to fix it once and correctly: Please suggest how to change the service (even if it might break legacy systems).
