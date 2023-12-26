From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.17.2 -> 0.18.0
Date: Tue, 26 Dec 2023 23:22:22 +0000
Message-ID: <276411.c1869817887@nixpkgs.nixlore.dev>
In-Reply-To: <276411@nixpkgs.nixlore.dev>
References: <276411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276411#issuecomment-1869817887
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen this in rust yet, but it may be a similar thing to go's `proxyVendor` requirement for packages with problems with case sensitive names. I don't think rust has an equivalent at the moment... It may be easiest to have a hash for darwin and linux separately for now?
