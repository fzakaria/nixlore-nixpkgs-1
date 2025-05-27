From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Tue, 27 May 2025 15:21:55 +0000
Message-ID: <411350.c2912995483@nixpkgs.nixlore.dev>
In-Reply-To: <411350@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#issuecomment-2912995483
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comments. I've noticed this build might include TS 5.9 features. While their npmjs tarball still reflects the TS 5.8 spec, this build appears to have adopted TS 5.9 changes in node_modules/typescript/lib/lib.es2015.symbol.wellknown.d.ts.
I'll try to use npmjs tarball for the build source if we can put the entire package.json in this repository.
