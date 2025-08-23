From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Sat, 23 Aug 2025 05:58:59 +0000
Message-ID: <383225.c3216348697@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3216348697
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's nearly _impossible_ for anyone to have a configuration out their that works without hacking the service file or mucking with permissions.

If you have started using package when it was first released, you'd run into this issue. I have several systems which will break.

However, I think, it might be better to fix it in a proper way and break legacy systems than to keep an odd workaround just for a few installs (dozens, hundreds?).

What do you think about introducing a proper fix -- even if it breaks legacy installs?
