From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs/redirects: implement mass move of identifiers
Date: Tue, 27 May 2025 15:53:18 +0000
Message-ID: <411426.c2913098649@nixpkgs.nixlore.dev>
In-Reply-To: <411426@nixpkgs.nixlore.dev>
References: <411426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411426#issuecomment-2913098649
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the general idea because it sure will be useful in the future if we were to split out big chunks to be rendered on one page, for example the library.

Implementation wise this primarily needs usage instructions, and we really shouldn't parse error messages, which is both ugly and brittle. 

I understand this is just to show the principle for now, and I currently don't see exactly how we could elegantly split the "give me machine readable migration instructions" mode from human-readable mode elegantly. @Alejandrosame any ideas?
