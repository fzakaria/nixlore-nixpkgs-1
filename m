From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwerty-fr: fix xbd support.
Date: Fri, 14 Feb 2025 11:15:56 +0000
Message-ID: <381998.c2659023901@nixpkgs.nixlore.dev>
In-Reply-To: <381998@nixpkgs.nixlore.dev>
References: <381998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381998#issuecomment-2659023901
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So reading a bit more context on the linked bug: shouldn't those files be upstreamed? Other distributions are going to need the exact same solution, and I noticed that the reported noted they wanted  to get it listed as alternative to the US layout, rather than "Other" (so if they get updated, suddenly we need to update them ourselves, rather than get updates from upstream).

In my opinion, I'd try to get the files upstreamed with a PR (rather than inlined in our package), then install them in the package definition.
