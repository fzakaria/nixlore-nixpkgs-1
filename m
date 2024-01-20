From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: turbo-1.10.16
Date: Sat, 20 Jan 2024 05:05:13 +0000
Message-ID: <282183.c1901752959@nixpkgs.nixlore.dev>
In-Reply-To: <282183@nixpkgs.nixlore.dev>
References: <282183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282183#issuecomment-1901752959
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you care about 1.10.x specifically? It looks like the source itself is broken... we could try to patch it, but 1.10.17 never got released and 1.11.x is the new current one. It may be easier to upgrade this one instead.
