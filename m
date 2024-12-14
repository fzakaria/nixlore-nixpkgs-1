From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Sat, 14 Dec 2024 05:10:16 +0000
Message-ID: <359145.c2542824242@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2542824242
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this could be the reason: https://github.com/ocaml/dune/blob/main/.gitattributes#L6 - Git has to process these files after checking them out.
I’m not sure why it would produce different results on different file systems though. Does Git mix up settings for file names with the ones for the content?..
