From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Wed, 03 Apr 2024 15:38:42 +0000
Message-ID: <300055.c2034951232@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034951232
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Rolling back to a 2 year old version isn't a great solution either, though--there are API changes, CVEs
> 
> Serious questions — are there any CVEs _fixed_ (not introduced…) during that time? `xz` was in a stable state before that, and seemed to work OK-ish (there were criticisms about suitability for long term storage, but those are a different story anyway)

I believe there is at least one. Will try to find a reference.

> Harder question — are there API changes that are used by software we care about?

We can try it and see. I'm attempting to switch my own system to the xz-unscathed branch, but that rebuild will probably take another day. ...it isn't even a desktop.
