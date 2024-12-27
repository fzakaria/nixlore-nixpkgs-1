From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages: doc containers still not appearing in binary cache
Date: Fri, 27 Dec 2024 12:45:44 +0000
Message-ID: <367072.c2563669198@nixpkgs.nixlore.dev>
In-Reply-To: <367072@nixpkgs.nixlore.dev>
References: <367072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367072#issuecomment-2563669198
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds correct, but I don't recall much anymore.  We really do want to avoid Hydra jobs for each individual texlive package.  The heaps of "cheap" jobs are a problem even without adding these.
