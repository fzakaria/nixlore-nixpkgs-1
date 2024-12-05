From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: update GitHub names
Date: Thu, 05 Dec 2024 18:01:29 +0000
Message-ID: <362107.c2521073077@nixpkgs.nixlore.dev>
In-Reply-To: <362107@nixpkgs.nixlore.dev>
References: <362107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362107#issuecomment-2521073077
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just skip the lock file. This is a script someone needs to run every year or so where deps locking isn't critical.

Edit: Also, having this one small lock file for an in-tree script would be fine IMHO. https://github.com/NixOS/nixpkgs/issues/327064 is more concerned with having it for packages as we have orders of magnitudes more packages than in-tree scripts and it's usually avoidable for packages.
