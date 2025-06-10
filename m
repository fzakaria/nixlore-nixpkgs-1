From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Tue, 10 Jun 2025 15:18:11 +0000
Message-ID: <383225.c2959677552@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-2959677552
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, of course. With these changes, the service will not start anymore. I don't see any errors in the logs but the memory consumption increases continiously. 

I don't have any special configuration, just a VM running this service, nothing more. Once I make the changes, the services will not start.
