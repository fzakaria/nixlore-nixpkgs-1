From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Fri, 02 Aug 2024 11:57:02 +0000
Message-ID: <318614.c2265199459@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2265199459
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm happy with the implementation, now we just need to confirm this still works.
We might want to add, sooner rather than later but maybe not yet, a manual section on "Writing __structuredAttrs-compatible hooks". E.g. `cmakeFlags+="..."` is fairly widespread and many may not be aware of `prependToVar` (I wasn't)
