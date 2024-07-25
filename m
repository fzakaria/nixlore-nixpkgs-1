From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.*: disable strictDeps
Date: Thu, 25 Jul 2024 05:14:34 +0000
Message-ID: <329822.c2249458643@nixpkgs.nixlore.dev>
In-Reply-To: <329822@nixpkgs.nixlore.dev>
References: <329822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329822#issuecomment-2249458643
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind this as a solution, but also, things really shouldn't break here really, and most if not all the inputs should be in their right places already. I can try rebuilding kdePackages with your patch applied, or we can do it in a staging cycle.
