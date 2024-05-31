From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 31 May 2024 16:31:56 +0000
Message-ID: <294504.c2142611640@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2142611640
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 

> Not aware of any policy. Given how painful the postgresql 15 fallout was right before 23.11 I want to see this a few months before a new NixOS release will be cut (as in, now may be a good time for instance).

I don't know about that fallout. Was this about server-side, i.e. upgrading of clusters or so - or was this about updating all packages in nixpkgs depending on libpq?
