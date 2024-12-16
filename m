From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Allow commutation with pkgsLLVM
Date: Mon, 16 Dec 2024 08:19:23 +0000
Message-ID: <363855.c2544888802@nixpkgs.nixlore.dev>
In-Reply-To: <363855@nixpkgs.nixlore.dev>
References: <363855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363855#issuecomment-2544888802
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opposed to landing this, because it introduces inconsistency between the different package sets, again - even more than we already have right now. #303849 on the other side removes those inconsistencies - especially after the latest changes a few days ago. I'm very confident in #303849 and will push that forward.
