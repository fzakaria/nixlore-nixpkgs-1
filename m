From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mupdf: 1.23.0 -> 1.23.5; only build and install shared libraries
Date: Fri, 27 Oct 2023 23:27:57 +0000
Message-ID: <261113.c1783609754@nixpkgs.nixlore.dev>
In-Reply-To: <261113@nixpkgs.nixlore.dev>
References: <261113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261113#issuecomment-1783609754
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so I've rebased this to fix a merge conflict, I added support for building the C++ and Python bindings to MuPDF and fixed PyMuPDF to use our own MuPDF build rather than building it's own

I _think_ I've untangled as much MuPDF stuff as I can at this point and I added myself as a maintainer for the package
