From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 10:29:30 +0000
Message-ID: <383225.c3213888048@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3213888048
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I played around with this in a VM, and I'm not exactly sure how to handle migration, so I've updated this PR to change behaviour only on `stateVersion >= 25.11`.
> 
> @FabianRig what do you think about this?

Sorry for taking to long to reply (holidays...). Your fix looks good to me, however, I don't understand why there is "//" in line 100?!
